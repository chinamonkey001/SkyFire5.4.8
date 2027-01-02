SkyFire_548 数据库法术热修（world 库）使用说明
=================================================

建表脚本：
  sql/custom/spell_hotfix/01_world_spell_hotfix_tables.sql

加载流程：
  1. 服务端先加载客户端 DBC（MOP/Data/dbc 和 db2）；DB2 数据仍走原有加载器。
  2. 所有法术相关 DBC 加载完毕后、SpellInfo 构建之前，调用 LoadSpellHotfixes()。
  3. 先查询 world.hotfix_spell_* 中存在的行，按主键覆盖内存中的 DBC 行；
     表和行不存在时，原 DBC 数据完全不变。
  4. 之后才构建 SpellInfo、分类缓存等派生数据。

通用规则：
  - 所有表都以 Id 为主键，TemplateId 可空。
  - 只覆盖非 NULL 的列；NULL 列保留模板/原 DBC 的值。
  - 写入已存在的 Id 且 TemplateId 为 NULL：复制该 Id 的原 DBC 行后覆盖指定字段。
  - 写入已存在的 Id 且指定 TemplateId：以 TemplateId 的行为模板重建该 Id，再覆盖字段。
  - 写入新的 Id 且指定 TemplateId：从模板行创建新记录；不指定 TemplateId 会跳过并报错。
  - Comment 仅用于备注，不参与加载。

修改已有法术的注意事项：
  - hotfix_spell_misc / hotfix_spell_aura_options / hotfix_spell_cooldowns /
    hotfix_spell_levels 等子表可能被多个法术共用同一个 DBC 行 Id。
    如果直接覆盖已有子表 Id，会影响所有引用该行的法术。
    正确做法：在对应 hotfix_spell_* 表里用新 Id + TemplateId 复制一行，
    再在 hotfix_spell 里把目标法术的对应 *Id 字段指向新行。
  - hotfix_spell_effect 按 EffectSpellId + EffectIndex 归属到具体法术，
    修改已有法术时直接写原效果行 Id 即可；不要新增同槽位行去覆盖旧行，
    因为运行时会优先使用原始默认难度行。
  - 修改法术名称只对服务端内存中的 SpellEntry.SpellName 生效；客户端界面
    名称仍受客户端 DBC/本地化数据影响。
  - 运行时的 spell_script_names、spell_proc_event、spell_linked_spell、
    spell_bonus_data 等旧表继续照常读取；新法术如需这些规则，要按新法术
    ID 额外插入对应旧表配置。

新增法术示例（以 133 火球术为模板，创建 2000000）：
  INSERT INTO hotfix_spell (Id, TemplateId, SpellName, Comment)
  VALUES (2000000, 133, '自定义火球术', 'new spell test');
  只写这一行时，服务端会自动从模板 133 复制 SpellEffect 行到新法术 ID，
  并把所有 EffectSpellId 改为 2000000。SpellMisc 等其他子表默认继续共享
  模板的只读行；需要改施法时间等字段时，再复制对应子表行并修改
  hotfix_spell 的 *Id 引用。

修改已有法术示例（改法术 133 的第 0 个效果基础点数）：
  INSERT INTO hotfix_spell_effect (Id, EffectBasePoints, Comment)
  VALUES (91, 99, 'adjust fireball base points');
  Id=91 是 SpellEffect.dbc 中 EffectSpellId=133、EffectIndex=0 的原始行。

客户端可视效果（SpellVisual）：
  - SpellMisc.SpellVisual 只影响服务端读取；客户端仍使用自己本地的
    SpellVisual.db2。因此仅改 hotfix_spell_misc.SpellVisual=0 不会去掉客户端特效。
  - 服务端现在额外加载 SpellVisual.db2，并在内存中把 30939 专用的
    SpellVisual 7822 的 ImpactKit/StateKit 置 0。
  - 在 world.hotfix_data 写入 entry=7822、type=4146370265（SpellVisual 表哈希）
    后，玩家登录时服务端会通过 SMSG_HOTFIX_NOTIFY_BLOB 通知客户端，并在客户端
    CMSG_REQUEST_HOTFIX 请求时用 SMSG_DB_REPLY 下发修改后的 SpellVisual 行；
    不需要修改客户端文件，但玩家需要重新登录才能收到该通知。

叠加（StackAmount）示例：
  - 30939 的 hotfix_spell_aura_options 行 Id=2000003（模板 38，StackAmount=255），
    hotfix_spell 行 Id=30939 的 SpellAuraOptionsId 指向它。
  - 堆叠时 AuraEffect 的数值会乘以层数。
