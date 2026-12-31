SkyFire_548 四块功能移植 - 数据库与配置交付说明（2026-12-31）
==============================================================

源码与构建
----------
- 源码已完成移植并编译：G:\WOW Sever\548_MOP\20261228\SkyFire_548\build\bin\Release\worldserver.exe
- 未自动覆盖运行目录 MOP 中的 worldserver.exe / worldserver.conf，请按需备份后手动部署。

SQL 文件（按库分别执行）
-----------------------
1) characters 库：
   mysql ... characters < 01_characters_custom_tables.sql
   - custom_transmogrification
   - custom_transmogrification_sets

2) auth 库（登录库）：
   mysql ... auth < 02_auth_currency_transactions.sql
   - currency_transactions

3) world 库：
   mysql ... world < 03_world_transmog_teleport.sql
   - skyfire_string 15008-15033（默认文本）
   - npc_text 300000-300004、601083、601084
   - creature_template 190000（Teleport，ScriptName=npc_teleport）
   - creature_template 190011（Transmogrification，ScriptName=npc_transmogrifier）
   - creature 刷新点 GUID 9008001/9008002（暴风城坐标示例，可自行调整或用 GM 命令 .npc add）

4) world 库（多语言补充，需在 03 之后执行）：
   mysql ... world < 05_world_localization.sql
   - 补齐 15008-15033 的 content_loc4 中文
   - 新增 npc_teleport 菜单 15034-15234（content_loc4 中文、content_loc8 俄文）
   - 新增 npc_teleport 提示 15235-15236
   - 新增幻化界面文本 16000-16015、AHBot 命令文本 16016-16020
   - 写入 locales_npc_text（300000-300004、601083、601084）中文
   - 写入 locales_creature（190000、190011）中文名称与副标题

   注意：GUID 190011 已被 world.creature 中另一个 NPC 占用，因此刷新点使用 9008001/9008002。
   如与现有数据冲突，请删除该段并改用游戏内 .npc add 190000 / .npc add 190011。

配置
----
将 04_config_additions.conf 的内容追加到运行目录的 worldserver.conf。
关键点：
- AuctionHouseBot.Account 不要用 0，改为真实存在的账号 ID（建议专用账号）。
- Currency.Log.* 当前源码含义：0 = 记录，-1 = 关闭（按 CustomLogs 配置语义）。
- Transmogrification.* 与 Played.Time.Reward.* 不写也会使用源码默认值。

部署与验证
----------
1. 备份 MOP\worldserver.exe 与 MOP\worldserver.conf。
2. 复制 build\bin\Release\worldserver.exe 到 MOP\。
3. 追加配置，执行上述 SQL。
4. 启动 worldserver，检查日志：
   - 无脚本注册/配置加载报错
   - AHBot 初始化日志中拍到拍卖师数量不为 0
5. 游戏内验证：
   - `.npc add 190000` / `.npc add 190011`（若 SQL 刷新点未生成）
   - 与传送员对话打开传送菜单
   - 与幻化师对话打开幻化菜单并测试一次幻化保存/重登
   - `.ahbot status all` 查看 AHBot 状态
   - 交易/任务奖励后查询 auth.currency_transactions

源码中已知注意点
----------------
- CustomLogs 已接入：TradeHandler（玩家交易）、PlayerQuestState（任务金币奖励）。
  其余源端日志点（Loot/Mail/Auction/Sell/GuildBank/Transmog/BlackMarket）尚未全部接入。
- AHBot 拍卖师从 world.creature 中带 UNIT_NPC_FLAG_AUCTIONEER 的真实 NPC 选取；
  若日志提示 no auctioneer creature，请确认 world 库存在拍卖师刷新点。
- 源端 AHBot MinTime 实现保留原样（GetMinTime 结果可能恒为 1），未改动。
