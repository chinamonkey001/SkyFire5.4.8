#!/usr/bin/env python3
"""Dump a 5.4.8 spell and its linked DBC rows for hotfix preparation.

Reads the extracted DBC files from the server Data/dbc directory. All fields in
the spell-related DBC tables are 4-byte values, so field offsets are simply
field_index * 4.
"""
import argparse
import json
import os
import struct

FORMATS = {
    "Spell": "nsxxxixxxiiiiiiiiiiiiiiii",
    "SpellAuraOptions": "dxxiiiixx",
    "SpellAuraRestrictions": "dxxiiiiiiii",
    "SpellCastingRequirements": "dixxixi",
    "SpellCastTimes": "dixx",
    "SpellCategories": "dxxiiiiiii",
    "SpellCategory": "nixxii",
    "SpellClassOptions": "dxiiiii",
    "SpellCooldowns": "dxxiii",
    "SpellDuration": "diii",
    "SpellEffect": "niifiiiffiiiiiifiifiiiiixiiiix",
    "SpellEquippedItems": "dxxiii",
    "SpellInterrupts": "dxxixixi",
    "SpellLevels": "dxxiii",
    "SpellMisc": "dxxiiiiiiiiiixxxxiiifiiiii",
    "SpellPower": "dixiiiiixffix",
    "SpellRadius": "nffxf",
    "SpellRange": "nffffixx",
    "SpellRuneCost": "niiiii",
    "SpellScaling": "diiiifiii",
    "SpellShapeshift": "dixixx",
    "SpellTargetRestrictions": "dxxffixii",
    "SpellTotems": "diiii",
}

# Format field positions referenced by Spell.dbc references.
SPELL_LINKS = {
    "runeCostID": ("SpellRuneCost", 5),
    "SpellScalingId": ("SpellScaling", 9),
    "SpellAuraOptionsId": ("SpellAuraOptions", 10),
    "SpellAuraRestrictionsId": ("SpellAuraRestrictions", 11),
    "SpellCastingRequirementsId": ("SpellCastingRequirements", 12),
    "SpellCategoriesId": ("SpellCategories", 13),
    "SpellClassOptionsId": ("SpellClassOptions", 14),
    "SpellCooldownsId": ("SpellCooldowns", 15),
    "SpellEquippedItemsId": ("SpellEquippedItems", 16),
    "SpellInterruptsId": ("SpellInterrupts", 17),
    "SpellLevelsId": ("SpellLevels", 18),
    "SpellReagentsId": ("SpellReagents", 19),
    "SpellShapeshiftId": ("SpellShapeshift", 20),
    "SpellTargetRestrictionsId": ("SpellTargetRestrictions", 21),
    "SpellTotemsId": ("SpellTotems", 22),
    "SpellMiscId": ("SpellMisc", 24),
}


class DbcTable:
    def __init__(self, path, fmt):
        self.path = path
        self.fmt = fmt
        with open(path, "rb") as f:
            data = f.read()
        magic, record_count, field_count, record_size, string_size = struct.unpack_from("<5I", data, 0)
        if data[:4] != b"WDBC":
            raise ValueError("%s is not a WDBC file" % path)
        if field_count != len(fmt):
            raise ValueError("%s field count %d != format length %d" % (path, field_count, len(fmt)))
        self.data = data
        self.record_count = record_count
        self.record_size = record_size
        self.string_size = string_size
        self.records_offset = 20
        self.strings_offset = 20 + record_count * record_size
        self.index = {}
        for row in range(record_count):
            rec_off = self.records_offset + row * record_size
            index = struct.unpack_from("<I", data, rec_off)[0]
            self.index.setdefault(index, []).append(rec_off)

    def values(self, rec_off):
        out = []
        for i, ch in enumerate(self.fmt):
            if ch == "x":
                out.append(None)
                continue
            raw = struct.unpack_from("<I", self.data, rec_off + i * 4)[0]
            if ch == "s":
                end = self.data.index(b"\0", self.strings_offset + raw)
                out.append(self.data[self.strings_offset + raw:end].decode("utf-8", "replace"))
            elif ch == "f":
                out.append(struct.unpack("<f", struct.pack("<I", raw))[0])
            elif ch in "dn":
                # Both d and n are index columns; i is a plain integer.
                out.append(raw)
            elif ch == "i":
                out.append(struct.unpack("<i", struct.pack("<I", raw))[0])
            else:
                out.append(raw)
        return out

    def lookup(self, record_id):
        matches = self.index.get(record_id)
        if not matches:
            return None
        return self.values(matches[0])


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--dbc-dir", required=True)
    parser.add_argument("--spell-id", type=int, required=True)
    parser.add_argument("--json", action="store_true")
    args = parser.parse_args()

    spell_table = DbcTable(os.path.join(args.dbc_dir, "Spell.dbc"), FORMATS["Spell"])
    spell_values = spell_table.lookup(args.spell_id)
    if spell_values is None:
        raise SystemExit("Spell %d not found" % args.spell_id)

    result = {"Spell": {"format": FORMATS["Spell"], "values": spell_values}, "effects": [], "links": {}}

    effect_path = os.path.join(args.dbc_dir, "SpellEffect.dbc")
    if os.path.exists(effect_path):
        effect_table = DbcTable(effect_path, FORMATS["SpellEffect"])
        for row in range(effect_table.record_count):
            rec_off = effect_table.records_offset + row * effect_table.record_size
            effect_spell_id = struct.unpack_from("<I", effect_table.data, rec_off + 27 * 4)[0]
            if effect_spell_id == args.spell_id:
                result["effects"].append(effect_table.values(rec_off))

    for link_name, (table_name, field_pos) in SPELL_LINKS.items():
        linked_id = spell_values[field_pos]
        if not linked_id:
            continue
        dbc_path = os.path.join(args.dbc_dir, table_name + ".dbc")
        if not os.path.exists(dbc_path):
            result["links"][link_name] = {"id": linked_id, "note": "DBC file missing"}
            continue
        table = DbcTable(dbc_path, FORMATS[table_name])
        values = table.lookup(linked_id)
        result["links"][link_name] = {
            "id": linked_id,
            "format": FORMATS[table_name],
            "values": values,
        }

    if args.json:
        print(json.dumps(result, ensure_ascii=False, indent=2))
        return

    print("Spell %d: format=%s" % (args.spell_id, FORMATS["Spell"]))
    for i, (ch, value) in enumerate(zip(FORMATS["Spell"], spell_values)):
        if ch != "x":
            print("  [%02d] %s %r" % (i, ch, value))
    for effect_index, effect_values in enumerate(result["effects"]):
        print("SpellEffect row %d: format=%s" % (effect_index, FORMATS["SpellEffect"]))
        for i, (ch, value) in enumerate(zip(FORMATS["SpellEffect"], effect_values)):
            if ch != "x":
                print("  [%02d] %s %r" % (i, ch, value))
    for link_name, row in result["links"].items():
        print("%s -> %s id=%s" % (link_name, row.get("format", ""), row["id"]))
        if "values" not in row or row["values"] is None:
            continue
        for i, (ch, value) in enumerate(zip(row["format"], row["values"])):
            if ch != "x":
                print("  [%02d] %s %r" % (i, ch, value))


if __name__ == "__main__":
    main()
