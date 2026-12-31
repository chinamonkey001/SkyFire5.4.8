/*
* This file is part of the Pandaria 5.4.8 Project. See THANKS file for Copyright information
*
* This program is free software; you can redistribute it and/or modify it
* under the terms of the GNU General Public License as published by the
* Free Software Foundation; either version 2 of the License, or (at your
* option) any later version.
*
* This program is distributed in the hope that it will be useful, but WITHOUT
* ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or
* FITNESS FOR A PARTICULAR PURPOSE. See the GNU General Public License for
* more details.
*
* You should have received a copy of the GNU General Public License along
* with this program. If not, see <http://www.gnu.org/licenses/>.
*/

/*
5.0
Transmogrification 3.3.5a - Gossip menu
By Rochet2
ScriptName for NPC:
Creature_Transmogrify
TODO:
Make DB saving even better (Deleting)? What about coding?
Fix the cost formula
-- Too much data handling, use default costs
Are the qualities right?
Blizzard might have changed the quality requirements.
(TC handles it with stat checks)
Cant transmogrify rediculus items // Foereaper: would be fun to stab people with a fish
-- Cant think of any good way to handle this easily, could rip flagged items from cata DB

alexkulya: добавить тексты для госсип меню.
           добавить тексты информационных окон.
           исправить обновление внешнего вида без релога.
           исправить удаление трансмута с отдельной вещи и со всех вещей.
           добавить невидимый трансмут.
*/

#include "CustomTransmogrification.h"
#pragma execution_character_set("UTF-8")

enum TransmogGossipStrings : int32
{
    LANG_TRANSMOGRIFY_INFO                 = 16000,
    LANG_TRANSMOGRIFY_MANAGE_SETS          = 16001,
    LANG_TRANSMOGRIFY_REMOVE_ALL           = 16002,
    LANG_TRANSMOGRIFY_CONFIRM_REMOVE_ALL   = 16003,
    LANG_TRANSMOGRIFY_UPDATE_MENU          = 16004,
    LANG_TRANSMOGRIFY_HOW_SETS_WORK        = 16005,
    LANG_TRANSMOGRIFY_SAVE_SET             = 16006,
    LANG_TRANSMOGRIFY_BACK                 = 16007,
    LANG_TRANSMOGRIFY_USE_SET              = 16008,
    LANG_TRANSMOGRIFY_CONFIRM_USE_SET      = 16009,
    LANG_TRANSMOGRIFY_DELETE_SET           = 16010,
    LANG_TRANSMOGRIFY_CONFIRM_DELETE_SET   = 16011,
    LANG_TRANSMOGRIFY_INSERT_SET_NAME      = 16012,
    LANG_TRANSMOGRIFY_CONFIRM_USE_ITEM     = 16013,
    LANG_TRANSMOGRIFY_REMOVE_ONE           = 16014,
    LANG_TRANSMOGRIFY_CONFIRM_REMOVE_ONE   = 16015
};

namespace
{
constexpr char const* ICON_BOOK       = "|TInterface/ICONS/INV_Misc_Book_11:26:26:-18:0|t";
constexpr char const* ICON_SETS       = "|TInterface/RAIDFRAME/UI-RAIDFRAME-MAINASSIST:26:26:-18:0|t";
constexpr char const* ICON_DISENCHANT = "|TInterface/ICONS/INV_Enchant_Disenchant:26:26:-18:0|t";
constexpr char const* ICON_UPDATE     = "|TInterface/PaperDollInfoFrame/UI-GearManager-Undo:26:26:-18:0|t";
constexpr char const* ICON_BACK       = "|TInterface/ICONS/Ability_Spy:26:26:-18:0|t";
constexpr char const* ICON_STATUE     = "|TInterface/ICONS/INV_Misc_Statue_02:26:26:-18:0|t";
constexpr char const* ICON_SAVE       = "|TInterface/GuildBankFrame/UI-GuildBankFrame-NewTab:26:26:-18:0|t";
constexpr char const* ICON_DELETE     = "|TInterface/PaperDollInfoFrame/UI-GearManager-LeaveItem-Opaque:26:26:-18:0|t";

std::string Localized(WorldSession* session, int32 entry)
{
    return session->GetSkyFireString(entry);
}

std::string IconText(char const* icon, std::string const& text)
{
    return std::string(icon) + text;
}

std::string FormatPresetConfirm(std::string const& formatText, std::string const& presetName)
{
    std::string result = formatText;
    size_t pos = result.find("%s");
    if (pos != std::string::npos)
        result.replace(pos, 2, presetName);
    return result;
}
}

class npc_transmogrifier : public CreatureScript
{
public:
    npc_transmogrifier() : CreatureScript("npc_transmogrifier") { }

    bool OnGossipHello(Player* player, Creature* creature)
    {
        WorldSession* session = player->GetSession();

        if (sTransmogrification->GetEnableTransmogInfo())
            player->ADD_GOSSIP_ITEM(GOSSIP_ICON_MONEY_BAG, IconText(ICON_BOOK, Localized(session, LANG_TRANSMOGRIFY_INFO)), EQUIPMENT_SLOT_END + 9, 0);

        for (uint8 slot = EQUIPMENT_SLOT_START; slot < EQUIPMENT_SLOT_END; ++slot)
        {
            if (const char* slotName = sTransmogrification->GetSlotName(slot, session))
            {
                Item* newItem = player->GetItemByPos(INVENTORY_SLOT_BAG_0, slot);
                uint32 entry = newItem ? sTransmogrification->GetFakeEntry(newItem->GetGUID()) : 0;
                std::string icon = entry ? sTransmogrification->GetItemIcon(entry, 26, 26, -18, 0) : sTransmogrification->GetSlotIcon(slot, 26, 26, -18, 0);
                player->ADD_GOSSIP_ITEM(GOSSIP_ICON_MONEY_BAG, icon + std::string(slotName), EQUIPMENT_SLOT_END, slot);
            }
	    }

    #ifdef PRESETS
        if (sTransmogrification->GetEnableSets())
            player->ADD_GOSSIP_ITEM(GOSSIP_ICON_MONEY_BAG, IconText(ICON_SETS, Localized(session, LANG_TRANSMOGRIFY_MANAGE_SETS)), EQUIPMENT_SLOT_END + 4, 0);
    #endif
        player->ADD_GOSSIP_ITEM_EXTENDED(GOSSIP_ICON_MONEY_BAG, IconText(ICON_DISENCHANT, std::string("|cffff0000") + Localized(session, LANG_TRANSMOGRIFY_REMOVE_ALL) + "|r"), EQUIPMENT_SLOT_END + 2, 0, Localized(session, LANG_TRANSMOGRIFY_CONFIRM_REMOVE_ALL), 0, false);
        player->ADD_GOSSIP_ITEM(GOSSIP_ICON_MONEY_BAG, IconText(ICON_UPDATE, Localized(session, LANG_TRANSMOGRIFY_UPDATE_MENU)), EQUIPMENT_SLOT_END + 1, 0);

        player->SEND_GOSSIP_MENU(DEFAULT_GOSSIP_MESSAGE, creature->GetGUID());
        return true;
    }

    bool OnGossipSelect(Player* player, Creature* creature, uint32 sender, uint32 action)
    {
        player->PlayerTalkClass->ClearMenus();
        WorldSession* session = player->GetSession();

        switch (sender)
        {
            case EQUIPMENT_SLOT_END:
                ShowTransmogItems(player, creature, action);
                break;
            case EQUIPMENT_SLOT_END + 1:
                OnGossipHello(player, creature);
                break;
            case EQUIPMENT_SLOT_END + 2:
            {
                bool removed = false;
                SQLTransaction trans = CharacterDatabase.BeginTransaction();

                for (uint8 slot = EQUIPMENT_SLOT_START; slot < EQUIPMENT_SLOT_END; ++slot)
                {
                    if (Item* newItem = player->GetItemByPos(INVENTORY_SLOT_BAG_0, slot))
                    {
                        if (!sTransmogrification->GetFakeEntry(newItem->GetGUID()))
                            continue;

                        sTransmogrification->DeleteFakeEntry(player, slot, newItem, &trans);
                        removed = true;
                    }
                }

                if (removed)
                {
                    session->SendNotification("%s", session->GetSkyFireString(LANG_ERR_UNTRANSMOG_OK));
                    player->CastSpell(player, 27123, true);
                    player->CastSpell(player, 51908, true);
                    CharacterDatabase.CommitTransaction(trans);
                }
                else
                    session->SendNotification(LANG_ERR_UNTRANSMOG_NO_TRANSMOGS);
                OnGossipHello(player, creature);
            }
            break;
            case EQUIPMENT_SLOT_END + 3:
            {
                if (Item* newItem = player->GetItemByPos(INVENTORY_SLOT_BAG_0, action))
                {
                    if (sTransmogrification->GetFakeEntry(newItem->GetGUID()))
                    {
                        sTransmogrification->DeleteFakeEntry(player, action, newItem);
                        session->SendNotification("%s", session->GetSkyFireString(LANG_ERR_UNTRANSMOG_OK));
                        player->CastSpell(player, 27123, true);
                        player->CastSpell(player, 51908, true);
                    }
                    else
                        session->SendNotification(LANG_ERR_UNTRANSMOG_NO_TRANSMOGS);
                }
                OnGossipSelect(player, creature, EQUIPMENT_SLOT_END, action);
            }
            break;
#ifdef PRESETS
            case EQUIPMENT_SLOT_END + 4:
            {
                if (!sTransmogrification->GetEnableSets())
                {
                    OnGossipHello(player, creature);
                    return true;
                }

                if (sTransmogrification->GetEnableSetInfo())
                    player->ADD_GOSSIP_ITEM(GOSSIP_ICON_MONEY_BAG, IconText(ICON_BOOK, Localized(session, LANG_TRANSMOGRIFY_HOW_SETS_WORK)), EQUIPMENT_SLOT_END + 10, 0);

                for (Transmogrification::presetIdMap::const_iterator it = sTransmogrification->presetByName[player->GetGUID()].begin(); it != sTransmogrification->presetByName[player->GetGUID()].end(); ++it)
                    player->ADD_GOSSIP_ITEM(GOSSIP_ICON_MONEY_BAG, std::string(ICON_STATUE) + it->second, EQUIPMENT_SLOT_END + 6, it->first);

                if (sTransmogrification->presetByName[player->GetGUID()].size() < sTransmogrification->GetMaxSets())
                    player->ADD_GOSSIP_ITEM(GOSSIP_ICON_MONEY_BAG, IconText(ICON_SAVE, Localized(session, LANG_TRANSMOGRIFY_SAVE_SET)), EQUIPMENT_SLOT_END + 8, 0);
                player->ADD_GOSSIP_ITEM(GOSSIP_ICON_MONEY_BAG, IconText(ICON_BACK, Localized(session, LANG_TRANSMOGRIFY_BACK)), EQUIPMENT_SLOT_END + 1, 0);
                player->SEND_GOSSIP_MENU(DEFAULT_GOSSIP_MESSAGE, creature->GetGUID());
            }
            break;
            case EQUIPMENT_SLOT_END + 5:
            {
                if (!sTransmogrification->GetEnableSets())
                {
                    OnGossipHello(player, creature);
                    return true;
                }
                // action = presetID
                for (Transmogrification::slotMap::const_iterator it = sTransmogrification->presetById[player->GetGUID()][action].begin(); it != sTransmogrification->presetById[player->GetGUID()][action].end(); ++it)
                {
                    if (Item* item = player->GetItemByPos(INVENTORY_SLOT_BAG_0, it->first))
                        sTransmogrification->PresetTransmog(player, item, it->second, it->first);
                }
                OnGossipSelect(player, creature, EQUIPMENT_SLOT_END + 6, action);
            }
            break;
            case EQUIPMENT_SLOT_END + 6:
            {
                if (!sTransmogrification->GetEnableSets())
                {
                    OnGossipHello(player, creature);
                    return true;
                }
                // action = presetID
                for (Transmogrification::slotMap::const_iterator it = sTransmogrification->presetById[player->GetGUID()][action].begin(); it != sTransmogrification->presetById[player->GetGUID()][action].end(); ++it)
                    player->ADD_GOSSIP_ITEM(GOSSIP_ICON_MONEY_BAG, sTransmogrification->GetItemIcon(it->second, 26, 26, -18, 0) + sTransmogrification->GetItemLink(it->second, session), sender, action);

                std::string const& presetName = sTransmogrification->presetByName[player->GetGUID()][action];
                player->ADD_GOSSIP_ITEM_EXTENDED(GOSSIP_ICON_MONEY_BAG, IconText(ICON_STATUE, Localized(session, LANG_TRANSMOGRIFY_USE_SET)), EQUIPMENT_SLOT_END + 5, action, Localized(session, LANG_TRANSMOGRIFY_CONFIRM_USE_SET) + presetName, 0, false);
                player->ADD_GOSSIP_ITEM_EXTENDED(GOSSIP_ICON_MONEY_BAG, IconText(ICON_DELETE, Localized(session, LANG_TRANSMOGRIFY_DELETE_SET)), EQUIPMENT_SLOT_END + 7, action, FormatPresetConfirm(Localized(session, LANG_TRANSMOGRIFY_CONFIRM_DELETE_SET), presetName), 0, false);
                player->ADD_GOSSIP_ITEM(GOSSIP_ICON_MONEY_BAG, IconText(ICON_BACK, Localized(session, LANG_TRANSMOGRIFY_BACK)), EQUIPMENT_SLOT_END + 4, 0);
                player->SEND_GOSSIP_MENU(DEFAULT_GOSSIP_MESSAGE, creature->GetGUID());
            }
            break;
            case EQUIPMENT_SLOT_END + 7:
            {
                if (!sTransmogrification->GetEnableSets())
                {
                    OnGossipHello(player, creature);
                    return true;
                }
                // action = presetID
                CharacterDatabase.PExecute("DELETE FROM `custom_transmogrification_sets` WHERE Owner = %u AND PresetID = %u", player->GetGUIDLow(), action);
                sTransmogrification->presetById[player->GetGUID()][action].clear();
                sTransmogrification->presetById[player->GetGUID()].erase(action);
                sTransmogrification->presetByName[player->GetGUID()].erase(action);

                OnGossipSelect(player, creature, EQUIPMENT_SLOT_END + 4, 0);
            }
            break;
            case EQUIPMENT_SLOT_END + 8:
            {
                if (!sTransmogrification->GetEnableSets() || sTransmogrification->presetByName[player->GetGUID()].size() >= sTransmogrification->GetMaxSets())
                {
                    OnGossipHello(player, creature);
                    return true;
                }

                uint32 cost = 0;
                bool canSave = false;

                for (uint8 slot = EQUIPMENT_SLOT_START; slot < EQUIPMENT_SLOT_END; ++slot)
                {
                    if (!sTransmogrification->GetSlotName(slot, session))
                        continue;

                    if (Item* newItem = player->GetItemByPos(INVENTORY_SLOT_BAG_0, slot))
                    {
                        uint32 entry = sTransmogrification->GetFakeEntry(newItem->GetGUID());

                        if (!entry)
                            continue;

                        const ItemTemplate* temp = sObjectMgr->GetItemTemplate(entry);

                        if (!temp)
                            continue;

                        if (!sTransmogrification->SuitableForTransmogrification(player, temp))
                            continue;

                        cost += sTransmogrification->GetSpecialPrice(temp);
                        canSave = true;
                        player->ADD_GOSSIP_ITEM(GOSSIP_ICON_MONEY_BAG, sTransmogrification->GetItemIcon(entry, 26, 26, -18, 0) + sTransmogrification->GetItemLink(entry, session), EQUIPMENT_SLOT_END + 8, 0);
                    }
                }

                if (canSave)
                    player->ADD_GOSSIP_ITEM_EXTENDED(GOSSIP_ICON_MONEY_BAG, IconText(ICON_SAVE, Localized(session, LANG_TRANSMOGRIFY_SAVE_SET)), 0, 0, Localized(session, LANG_TRANSMOGRIFY_INSERT_SET_NAME), cost*sTransmogrification->GetSetCostModifier() + sTransmogrification->GetSetCopperCost(), true);

                player->ADD_GOSSIP_ITEM(GOSSIP_ICON_MONEY_BAG, IconText(ICON_UPDATE, Localized(session, LANG_TRANSMOGRIFY_UPDATE_MENU)), sender, action);
                player->ADD_GOSSIP_ITEM(GOSSIP_ICON_MONEY_BAG, IconText(ICON_BACK, Localized(session, LANG_TRANSMOGRIFY_BACK)), EQUIPMENT_SLOT_END + 4, 0);
                player->SEND_GOSSIP_MENU(DEFAULT_GOSSIP_MESSAGE, creature->GetGUID());
            }
            break;
            case EQUIPMENT_SLOT_END + 10:
            {
                player->ADD_GOSSIP_ITEM(GOSSIP_ICON_MONEY_BAG, IconText(ICON_BACK, Localized(session, LANG_TRANSMOGRIFY_BACK)), EQUIPMENT_SLOT_END + 4, 0);
                player->SEND_GOSSIP_MENU(sTransmogrification->GetSetNpcText(), creature->GetGUID());
            }
            break;
#endif
            case EQUIPMENT_SLOT_END + 9:
            {
                player->ADD_GOSSIP_ITEM(GOSSIP_ICON_MONEY_BAG, IconText(ICON_BACK, Localized(session, LANG_TRANSMOGRIFY_BACK)), EQUIPMENT_SLOT_END + 1, 0);
                player->SEND_GOSSIP_MENU(sTransmogrification->GetTransmogNpcText(), creature->GetGUID());
            }
            break;
            default:
            {
                if (!sender && !action)
                {
                    OnGossipHello(player, creature);
                    return true;
                }
                // sender = slot, action = display
                TransmogTrinityStrings res = sTransmogrification->Transmogrify(player, MAKE_NEW_GUID(action, 0, HIGHGUID_ITEM), sender);

                if (res == LANG_ERR_TRANSMOG_OK)
                {
                    session->SendNotification("%s", session->GetSkyFireString(LANG_ERR_TRANSMOG_OK));
                    player->CastSpell(player, 64784, true);
                    player->CastSpell(player, 72313, true);
                }
                else
                    session->SendNotification(res);

                OnGossipSelect(player, creature, EQUIPMENT_SLOT_END, sender);
            }
            break;
        }
        return true;
    }

#ifdef PRESETS
    bool OnGossipSelectCode(Player* player, Creature* creature, uint32 sender, uint32 action, const char* code)
    {
        player->PlayerTalkClass->ClearMenus();

        if (sender || action)
            return true;

        if (!sTransmogrification->GetEnableSets())
        {
            OnGossipHello(player, creature);
            return true;
        }

        std::string name(code);

        if (name.find('"') != std::string::npos || name.find('\\') != std::string::npos)
            player->GetSession()->SendNotification(LANG_PRESET_ERR_INVALID_NAME);
        else
        {
            for (uint8 presetID = 0; presetID < sTransmogrification->GetMaxSets(); ++presetID)
            {
                if (sTransmogrification->presetByName[player->GetGUID()].find(presetID) != sTransmogrification->presetByName[player->GetGUID()].end())
                    continue;

                int64 cost = 0;
                std::map<uint8, uint32> items;

                for (uint8 slot = EQUIPMENT_SLOT_START; slot < EQUIPMENT_SLOT_END; ++slot)
                {
                    if (!sTransmogrification->GetSlotName(slot, player->GetSession()))
                        continue;

                    if (Item* newItem = player->GetItemByPos(INVENTORY_SLOT_BAG_0, slot))
                    {
                        uint32 entry = sTransmogrification->GetFakeEntry(newItem->GetGUID());

                        if (!entry)
                            continue;

                        const ItemTemplate* temp = sObjectMgr->GetItemTemplate(entry);

                        if (!temp)
                            continue;

                        if (!sTransmogrification->SuitableForTransmogrification(player, temp))
                            continue;

                        cost += sTransmogrification->GetSpecialPrice(temp);
                        items[slot] = entry;
                    }
                }

                if (items.empty())
                    break;

                cost *= sTransmogrification->GetSetCostModifier();
                cost += sTransmogrification->GetSetCopperCost();

                if (!player->HasEnoughMoney(cost))
                {
                    player->GetSession()->SendNotification(LANG_ERR_TRANSMOG_NOT_ENOUGH_MONEY);
                    break;
                }

                std::ostringstream ss;

                for (std::map<uint8, uint32>::iterator it = items.begin(); it != items.end(); ++it)
                {
                    ss << uint32(it->first) << ' ' << it->second << ' ';
                    sTransmogrification->presetById[player->GetGUID()][presetID][it->first] = it->second;
                }
                sTransmogrification->presetByName[player->GetGUID()][presetID] = name;
                CharacterDatabase.PExecute("REPLACE INTO `custom_transmogrification_sets` (`Owner`, `PresetID`, `SetName`, `SetData`) VALUES (%u, %u, \"%s\", \"%s\")", player->GetGUIDLow(), uint32(presetID), name.c_str(), ss.str().c_str());

                if (cost)
                    player->ModifyMoney(-cost);
                break;
            }
        }

        OnGossipSelect(player, creature, EQUIPMENT_SLOT_END + 4, 0);
        return true;
    }
#endif

    void ShowTransmogItems(Player* player, Creature* creature, uint8 slot)
    {
        WorldSession* session = player->GetSession();
        Item* oldItem = player->GetItemByPos(INVENTORY_SLOT_BAG_0, slot);

        if (oldItem)
        {
            uint32 limit = 0;
            uint32 price = sTransmogrification->GetSpecialPrice(oldItem->GetTemplate());
            price *= sTransmogrification->GetScaledCostModifier();
            price += sTransmogrification->GetCopperCost();
            std::ostringstream ss;
            ss << std::endl;

            if (sTransmogrification->GetRequireToken())
                ss << std::endl << std::endl << sTransmogrification->GetTokenAmount() << " x " << sTransmogrification->GetItemLink(sTransmogrification->GetTokenEntry(), session);

            for (uint8 i = INVENTORY_SLOT_ITEM_START; i < INVENTORY_SLOT_ITEM_END; ++i)
            {
                if (limit > MAX_OPTIONS)
                    break;

                Item* newItem = player->GetItemByPos(INVENTORY_SLOT_BAG_0, i);

                if (!newItem)
                    continue;

                if (!sTransmogrification->CanTransmogrifyItemWithItem(player, oldItem->GetTemplate(), newItem->GetTemplate()))
                    continue;

                if (sTransmogrification->GetFakeEntry(oldItem->GetGUID()) == newItem->GetEntry())
                    continue;

                ++limit;

                player->ADD_GOSSIP_ITEM_EXTENDED(GOSSIP_ICON_MONEY_BAG, sTransmogrification->GetItemIcon(newItem->GetEntry(), 26, 26, -18, 0) + sTransmogrification->GetItemLink(newItem, session), slot, newItem->GetGUIDLow(), Localized(session, LANG_TRANSMOGRIFY_CONFIRM_USE_ITEM) + sTransmogrification->GetItemIcon(newItem->GetEntry(), 30, 30, -15, -10) + sTransmogrification->GetItemLink(newItem, session) + ss.str(), price, false);
            }

            for (uint8 i = INVENTORY_SLOT_BAG_START; i < INVENTORY_SLOT_BAG_END; ++i)
            {
                Bag* bag = player->GetBagByPos(i);

                if (!bag)
                    continue;

                for (uint32 j = 0; j < bag->GetBagSize(); ++j)
                {
                    if (limit > MAX_OPTIONS)
                        break;

                    Item* newItem = player->GetItemByPos(i, j);

                    if (!newItem)
                        continue;

                    if (!sTransmogrification->CanTransmogrifyItemWithItem(player, oldItem->GetTemplate(), newItem->GetTemplate()))
                        continue;

                    if (sTransmogrification->GetFakeEntry(oldItem->GetGUID()) == newItem->GetEntry())
                        continue;

                    ++limit;
                    player->ADD_GOSSIP_ITEM_EXTENDED(GOSSIP_ICON_MONEY_BAG, sTransmogrification->GetItemIcon(newItem->GetEntry(), 26, 26, -18, 0) + sTransmogrification->GetItemLink(newItem, session), slot, newItem->GetGUIDLow(), Localized(session, LANG_TRANSMOGRIFY_CONFIRM_USE_ITEM) + sTransmogrification->GetItemIcon(newItem->GetEntry(), 30, 30, -15, -10) + sTransmogrification->GetItemLink(newItem, session) + ss.str(), price, false);
                }
            }
        }

        player->ADD_GOSSIP_ITEM_EXTENDED(GOSSIP_ICON_MONEY_BAG, IconText(ICON_DISENCHANT, Localized(session, LANG_TRANSMOGRIFY_REMOVE_ONE)), EQUIPMENT_SLOT_END + 3, slot, Localized(session, LANG_TRANSMOGRIFY_CONFIRM_REMOVE_ONE), 0, false);
        player->ADD_GOSSIP_ITEM(GOSSIP_ICON_MONEY_BAG, IconText(ICON_UPDATE, Localized(session, LANG_TRANSMOGRIFY_UPDATE_MENU)), EQUIPMENT_SLOT_END, slot);
        player->ADD_GOSSIP_ITEM(GOSSIP_ICON_MONEY_BAG, IconText(ICON_BACK, Localized(session, LANG_TRANSMOGRIFY_BACK)), EQUIPMENT_SLOT_END + 1, 0);
        player->SEND_GOSSIP_MENU(DEFAULT_GOSSIP_MESSAGE, creature->GetGUID());
    }
};

class PS_Transmogrification : public PlayerScript
{
public:
    PS_Transmogrification() : PlayerScript("Player_Transmogrify") { }

    void OnLogin(Player* player, bool /*firstLogin*/)
    {
        uint64 playerGUID = player->GetGUID();
        sTransmogrification->entryMap.erase(playerGUID);
        QueryResult result = CharacterDatabase.PQuery("SELECT GUID, FakeEntry FROM custom_transmogrification WHERE Owner = %u", player->GetGUIDLow());

        if (result)
        {
            do
            {
                uint64 itemGUID = MAKE_NEW_GUID((*result)[0].GetUInt32(), 0, HIGHGUID_ITEM);
                uint32 fakeEntry = (*result)[1].GetUInt32();

                if (sObjectMgr->GetItemTemplate(fakeEntry))
                {
                    sTransmogrification->dataMap[itemGUID] = playerGUID;
                    sTransmogrification->entryMap[playerGUID][itemGUID] = fakeEntry;
                }
                else
                {
                    //sLog->outError(LOG_FILTER_SQL, "Item entry (Entry: %u, itemGUID: %u, playerGUID: %u) does not exist, ignoring.", fakeEntry, GUID_LOPART(itemGUID), player->GetGUIDLow());
                    // CharacterDatabase.PExecute("DELETE FROM custom_transmogrification WHERE FakeEntry = %u", fakeEntry);
                }
            } while (result->NextRow());

            for (uint8 slot = EQUIPMENT_SLOT_START; slot < EQUIPMENT_SLOT_END; ++slot)
            {
                if (Item* item = player->GetItemByPos(INVENTORY_SLOT_BAG_0, slot))
                    player->SetVisibleItemSlot(slot, item);
            }
        }

#ifdef PRESETS
        if (sTransmogrification->GetEnableSets())
            sTransmogrification->LoadPlayerSets(playerGUID);
#endif
    }

    void OnLogout(Player* player)
    {
        uint64 pGUID = player->GetGUID();

        for (Transmogrification::transmogData::const_iterator it = sTransmogrification->entryMap[pGUID].begin(); it != sTransmogrification->entryMap[pGUID].end(); ++it)
            sTransmogrification->dataMap.erase(it->first);

        sTransmogrification->entryMap.erase(pGUID);

#ifdef PRESETS
        if (sTransmogrification->GetEnableSets())
            sTransmogrification->UnloadPlayerSets(pGUID);
#endif
    }
};

class WS_Transmogrification : public WorldScript
{
public:
    WS_Transmogrification() : WorldScript("WS_Transmogrification") { }

    void OnConfigLoad(bool reload) override
    {
        if (reload)
            sTransmogrification->LoadConfig(reload);
    }

    void OnStartup() override
    {
        sTransmogrification->LoadConfig(false);
        //sLog->outInfo(LOG_FILTER_SERVER_LOADING, "Deleting non-existing transmogrification entries...");
        CharacterDatabase.Execute("DELETE FROM custom_transmogrification WHERE NOT EXISTS (SELECT 1 FROM item_instance WHERE item_instance.guid = custom_transmogrification.GUID)");

#ifdef PRESETS
        CharacterDatabase.Execute("DELETE FROM `custom_transmogrification_sets` WHERE NOT EXISTS(SELECT 1 FROM characters WHERE characters.guid = custom_transmogrification_sets.Owner)");
#endif
    }
};

void AddSC_transmog() 
{
    new npc_transmogrifier();
    new PS_Transmogrification();
    new WS_Transmogrification();
}
