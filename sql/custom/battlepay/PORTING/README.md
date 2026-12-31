# SkyFire_548 BattlePay（游戏内商城）移植手册

> 首次移植：2026-12-29（分支 `feature/port-trinity-systems`，提交 `dec00f6f57`）。
> 2026-12-29 二次补数据：商城数据换成 `G:\WOW Sever\548_MOP\world_MOP.sql` 的完整版（14 组 / 335 商品 / 336 条目），当前库内是 **07 + 08** 这套；旧的 E 数据（05 + 04）保留作历史和回滚。全过程与再生成方法见第 10 节。
> 目的：以后如果换新版 SkyFire_548 源码、换新库或再次换商城数据，只照本手册一步步做即可再次移植。
> 忘了怎么唤起：把本文件路径发给助手，说「按 `...\sql\custom\battlepay\PORTING\README.md` 里的《SkyFire_548 BattlePay 移植手册》继续/重新移植/更新商城数据」即可。
> 同目录文件与上一级目录的 `01/02/03/04/07/08_*.sql` 合起来是一套自包含材料（补丁 + 数据 + 语言包 + 工具脚本）。

## 0. 文件清单

| 路径 | 用途 |
|---|---|
| `PORTING/0001-Port-Battle-Pay-in-game-shop-from-pandaria_5.4.8.patch` | 源码补丁（21 个文件，+1729/−7），`git am` 直接打 |
| `PORTING/MODIFIED_FILES.md` | 改动文件逐项说明（每个文件改了什么） |
| `../01_auth_account_points.sql` | auth 库：`account.dp` 列 + `battlepay_log` 表 |
| `../02_world_battlepay_tables.sql` | world 库：7 张 `battle_pay_*` 表 DDL |
| `../03_world_battlepay_seed.sql` | 旧样例（5 商品/3 分组），仅冒烟测试；**与 05 / 07 互斥** |
| `../04_world_battlepay_locale_zhCN.sql` | 上一版（E 数据集）zhCN 语言包，12 组 / 169 商品 / 170 条目；**已被 08 取代**，仅供回滚或复用译文 |
| `PORTING/05_world_battlepay_full_data.sql` | 上一版（E 数据集）正式数据：12 组 / 169 商品 / 169 商品道具 / 170 条目；**已被 07 取代** |
| `../07_world_battlepay_worldmop_data.sql` | **当前正式数据（world_MOP.sql 完整商城）**：14 组 / 335 商品 / 335 商品道具 / 336 条目（含 2 类清洗修正，见第 10 节） |
| `../08_world_battlepay_worldmop_locale_zhCN.sql` | **当前 zhCN 语言包（配合 07）**：14 组 / 335 商品 / 336 条目全量汉化 |
| `PORTING/06_world_item_template_custom_21.sql` | 21 个自定义道具的 `item_template` 行（110001–110019、110100、110101）；07/08 仍需要它（两套数据共用这批道具） |
| `PORTING/tools/` | 数据导出、坐标/道具转换、语言包生成与校验、抓包解码脚本；`bp_en_dump.json` 为上一版英文快照 |
| `PORTING/tools/mop_shop/` | **world_MOP 商城数据流水线**：`prepare_worldmop_shop_data.py`（扫 world_MOP.sql 出 3 个 JSON）、`gen_worldmop_shop_sql.py`（JSON → 07/08，自带加载器约束自检）、`mop_shop_dump.json` / `mop_item_zhcn.json` / `old_e_map.json` |
| `PORTING/backup/` | 覆盖前备份：`backup_world_battlepay_seed_20261229.sql`（旧 5 商品种子）、`backup_world_battlepay_locale_20261229.sql`、`backup_world_battlepay_E_20261229.sql`（换成 world_MOP 数据前的 E 整套 7 张表） |

---

## 1. 编译环境（已在本机验证）

来源：`build\CMakeCache.txt` 与 WorkBuddy 分享的编译说明。

| 项 | 值 |
|---|---|
| 源码根 | `G:\WOW Sever\548_MOP\20261228\SkyFire_548` |
| 构建目录 | `build`（输出 `build\bin\Release\`） |
| 生成器 | `Visual Studio 18 2026`，平台 `x64`（MSVC 19.51 / VS2026） |
| Boost | 1.91，`C:/local/boost_1_91_0` |
| OpenSSL | 4.1.1，`C:/local/OpenSSL-4.1.1` |
| MySQL | 8.4 头/库：`D:/SOFTWARE/BUILD-TOOLS/Mysql_ALL/mysql-8.4.0-winx64`（`include` / `lib/libmysql.lib` / `lib/libmysql.dll`） |
| 选项 | `SCRIPTS=ON`、`TOOLS=ON`、`WITH_CXX_23_STD=ON`、`WITH_WARNINGS=OFF`、`CMAKE_INSTALL_PREFIX=C:/SkyFire_Files/Server` |

配置与编译命令（和现有 cache 一致；如 build 目录已存在可跳过 configure）：

```powershell
$src = 'G:\WOW Sever\548_MOP\20261228\SkyFire_548'
cmake -S $src -B "$src\build" -G "Visual Studio 18 2026" -A x64 `
  -DBOOST_ROOT=C:/local/boost_1_91_0 `
  -DOPENSSL_ROOT_DIR=C:/local/OpenSSL-4.1.1 `
  -DMYSQL_INCLUDE_DIR=D:/SOFTWARE/BUILD-TOOLS/Mysql_ALL/mysql-8.4.0-winx64/include `
  -DMYSQL_LIBRARY=D:/SOFTWARE/BUILD-TOOLS/Mysql_ALL/mysql-8.4.0-winx64/lib/libmysql.lib `
  -DMYSQL_DLL=D:/SOFTWARE/BUILD-TOOLS/Mysql_ALL/mysql-8.4.0-winx64/lib/libmysql.dll `
  -DSCRIPTS=ON -DTOOLS=ON -DWITH_CXX_23_STD=ON
cmake --build "$src\build" --config Release --target worldserver authserver -- -m
```

部署到运行目录 `G:\WOW Sever\548_MOP\20261228\MOP`：

- 复制 `build\bin\Release\worldserver.exe`、`authserver.exe`（以及同目录新旧 dll：`libmysql.dll`、`libcrypto-4-x64.dll`、`libssl-4-x64.dll` 等；运行目录已有则不必覆盖）
- 若 `worldserver.conf.dist` 有更新，参考其中的 `BattlePay.*` 段落写进 `MOP\worldserver.conf`（见第 4 节）

---

## 2. 源码移植步骤

1. 进仓库，切到移植分支（已有则直接用）：
   ```powershell
   cd 'G:\WOW Sever\548_MOP\20261228\SkyFire_548'
   git checkout -b feature/port-trinity-systems   # 已存在就 git checkout 该分支
   ```
2. 打补丁（新源码基线适用）：
   ```powershell
   git am 'sql\custom\battlepay\PORTING\0001-Port-Battle-Pay-in-game-shop-from-pandaria_5.4.8.patch'
   ```
   - 若新基线已经有该提交（`git log --oneline | findstr dec00f6f5`），跳过即可。
   - 若 `git am` 冲突，重点核对 `MODIFIED_FILES.md` 里标出的挂点：
     - `Opcodes.h/.cpp`：12 个 BattlePay opcode 枚举 + 客户端 4 个 CMSG（0x0812 / 0x0DE0 / 0x18B2 / 0x1886 → `STATUS_AUTHED` 挂 handler）与服务端 11 个 SMSG（含 **0x1ABF = GET_PRODUCT_LIST_RESPONSE**）
     - `World.h`：`CONFIG_BATTLE_PAY_STORE_ENABLED`、`CONFIG_BATTLE_PAY_CURRENCY`
     - `WorldSession.cpp`：`WorldSession::Update` 里 `sBattlePayMgr->Update(diff)`
     - `World.cpp`：`LoadConfigSettings` 读两项配置、`SetInitialWorldSettings` 调 `sBattlePayMgr->LoadFromDb()`、`AddSession_` 调 `SendBattlePayDistributionList(s)`
     - `LoginDatabase.h/.cpp`：3 条 prepared statement（读 dp / dp+ / dp−）
     - `AuthHandler.cpp`：登录包货币字段 `uint32(sBattlePayMgr->GetStoreCurrency())`
     - `CharacterHandler.cpp`：ingame shop 位改用 `sBattlePayMgr->IsStoreEnabled()`
     - `Player.h/.cpp`：`GetDonatePoints / DeleteDonatePointsCount / AddDonatePointsCount`
     - `worldserver.conf.dist`：`BattlePay.StoreEnabled = 0`、`BattlePay.Currency = 16`
     - `CMakeLists.txt`：`GLOB BattlePay/*.cpp *.h` 进 `game` 目标
3. 重新编译（第 1 节命令），把 exe 复制到 `MOP`。

---

## 3. 数据库移植（按顺序执行）

MySQL 客户端：`G:\WOW Sever\548_MOP\20261228\MOP\mysql-8.4.13-winx64\bin\mysql.exe`，`-uroot -p123456 --default-character-set=utf8mb4`。
**执行前先确认 MySQL 已启动**（本机是手动启动的 mysqld，没有注册成服务）。

```powershell
cd 'G:\WOW Sever\548_MOP\20261228\SkyFire_548\sql\custom\battlepay'
$my = 'G:\WOW Sever\548_MOP\20261228\MOP\mysql-8.4.13-winx64\bin\mysql.exe'
& $my -uroot -p123456 --default-character-set=utf8mb4 auth  -e "source 01_auth_account_points.sql"
& $my -uroot -p123456 --default-character-set=utf8mb4 world -e "source 02_world_battlepay_tables.sql"
# 商城数据：当前用 07 + 08（world_MOP 完整版，14/335/335/336）
& $my -uroot -p123456 --default-character-set=utf8mb4 world -e "source 07_world_battlepay_worldmop_data.sql"
& $my -uroot -p123456 --default-character-set=utf8mb4 world -e "source 08_world_battlepay_worldmop_locale_zhCN.sql"
& $my -uroot -p123456 --default-character-set=utf8mb4 world -e "source PORTING/06_world_item_template_custom_21.sql"
# 如果要回滚成上一版 E 数据集，把上面两行 07/08 换成 05 + 04（先恢复 PORTING/backup/backup_world_battlepay_E_20261229.sql 亦可）
```

说明（踩过的坑）：

- **01**：若 `account` 已有 `dp` 列（升级旧库时），先 `SHOW COLUMNS FROM account LIKE 'dp';` 有就跳过那条 `ALTER TABLE`。1 点 = 10000（`5.00 points` → `dp=50000`）。
- **02**：DDL 里 `battle_pay_group.name` 是 `varchar(16)`；05 开头会把它改成 `varchar(32)`（因为 E 原始组名 `Tokens and currency` 19 字符放不下）。07 的数据组名最长 16 字符（`Tokens and curre` / `Heart of Fear-NM`），varchar(16) 或 32 都能装；当前库是之前 05 留下的 varchar(32)，无需改动。
- **07**：从 `G:\WOW Sever\548_MOP\world_MOP.sql` 的 7 张 `battle_pay_*` 表按 SF 表结构整表替换生成，自带 `choiceType=1 / flags=47`（Promotion 83 是 `type=2 / flags=975`）。**相对源 dump 做了 2 处数据修正**（见第 10.3 节）：分组 13 的 83 条英文标题补空格、所有颜色码标题补 `|r`；商品 382（Magic Rooster Egg）错配的 item 29344 改成 46778。`battle_pay_product_items` 的 id 沿用源 dump 的 1..387 稀疏值（与 productId 同号），`battle_pay_group` / `product` / `entry` 的 id 也沿用源 dump（中间有缺号，正常）。
- **08**：配合 07 的 zhCN 语言包（14 / 335 / 336 行，`Locale='zhCN'`），已做全量汉化；详见第 10.4 节。
- **06**：来自 E `battle_pay_service_items.sql` 的 `item_template` INSERT，按 SF 的 138 列转换（去掉 `ScalingStatValue`、`RequiredDisenchantSkill`，加 `WDBVerified`）。共 21 个自定义道具（110001–110019、110100、110101）。**07/08 数据仍用到这 21 个道具**（WoW Token、点数、金币、游戏服务类商品），新库必须执行。其余 314 个商品道具全部是 SF `item_template` 已有物品（已核对 335/335 存在，无需额外导入 `item_template`）。
- **03 seed 与 05 / 07 互斥**：不要在生产库跑 03（它会把商品 TRUNCATE 回 5 件示例，locale ID 也会错配）。要跑 03 做冒烟测试，测完必须重新跑 07 + 08（或 05 + 04）。
- **04 与 08 互斥、05 与 07 互斥**：两套数据 ID 体系不同（E：12/169/170；world_MOP：14/335/336），不能混用。当前库里是 07 + 08。
- 未移植的部分：Gold / Tokens and Coins / Gaming Services / Promotion(83) 这几组服务类商品的实际发放脚本（E 的 `battle_pay_items.cpp` ItemScript，本移植没带）。商城显示、扣点、普通物品类商品邮件发放已验证正常；服务类先只做展示。

### 验收 SQL

```sql
SELECT COUNT(*) FROM battle_pay_group;             -- 14
SELECT COUNT(*) FROM battle_pay_product;           -- 335（choiceType 全 1、flags 47×334 + 975×1）
SELECT COUNT(*) FROM battle_pay_product_items;     -- 335
SELECT COUNT(*) FROM battle_pay_entry;             -- 336
SELECT COUNT(*) FROM battle_pay_group_locale;      -- 14  (Locale='zhCN')
SELECT COUNT(*) FROM battle_pay_product_locale;    -- 335 (Locale='zhCN')
SELECT COUNT(*) FROM battle_pay_entry_locale;      -- 336 (Locale='zhCN')
SELECT COUNT(*) FROM item_template WHERE entry IN (110001,110002,110003,110004,110005,110006,110007,110008,110009,110010,110011,110012,110013,110014,110015,110016,110017,110018,110019,110100,110101); -- 21
-- 分组条目数：1:1 / 2:76 / 3:18 / 4:48 / 7:2 / 9:6 / 10:8 / 11:8 / 13:83 / 14:86（5/6/8/12 源数据就是空组）
SELECT groupId, COUNT(*) FROM battle_pay_entry GROUP BY groupId ORDER BY groupId;
-- 引用完整性与加载器约束：下面各项全部应为 0
SELECT COUNT(*) FROM battle_pay_entry e LEFT JOIN battle_pay_product p ON p.id=e.productId WHERE p.id IS NULL;
SELECT COUNT(*) FROM battle_pay_entry e LEFT JOIN battle_pay_group g ON g.id=e.groupId WHERE g.id IS NULL;
SELECT COUNT(*) FROM battle_pay_product_items i LEFT JOIN item_template it ON it.entry=i.itemId WHERE i.itemId<>0 AND it.entry IS NULL;
SELECT COUNT(*) FROM battle_pay_product_locale l LEFT JOIN battle_pay_product p ON p.id=l.ID WHERE p.id IS NULL;
SELECT COUNT(*) FROM battle_pay_entry_locale l LEFT JOIN battle_pay_entry e ON e.id=l.ID WHERE e.id IS NULL;
SELECT COUNT(*) FROM battle_pay_product WHERE CHAR_LENGTH(title)>55 OR CHAR_LENGTH(description)>500 OR discount>99;
SELECT COUNT(*) FROM battle_pay_group WHERE CHAR_LENGTH(name)>16 OR type>=2;
SELECT COUNT(*) FROM battle_pay_entry WHERE banner>=4;
```

---

## 4. 运行配置（`MOP\worldserver.conf`）

```ini
BattlePay.StoreEnabled = 1
BattlePay.Currency = 3
```

- `dist` 默认是 `0`（关）和 `16`（BETA）；本次实测 `Currency = 3` 时客户端商城与扣点都正常。
- 改完需重启 worldserver。

---

## 5. 账号、点数与语言

- 充点：`UPDATE auth.account SET dp = 50000 WHERE username = '账号名';`（5.00 点；1 点 = 10000）。
- 汉化生效条件（已翻源码核对）：
  1. `auth.account.locale = 4`（zhCN）→ `WorldSession::GetSessionDbLocaleIndex() = 4`；`Common.cpp` 的 `localeNames` 顺序：`enUS0 koKR1 frFR2 deDE3 zhCN4 zhTW5 esES6 esMX7 ruRU8 itIT9 ptBR10 ptPT11`。
  2. `battle_pay_*_locale` 的 `Locale` 列必须**精确写 `zhCN`**（`GetLocaleByName` 是字符串精确匹配，写错会被当成 enUS 跳过）。
  3. 英文原文保留在 `battle_pay_group / battle_pay_product / battle_pay_entry` 里不动；locale 表只放译文，`GetLocaleString` 取到非空译文才覆盖，缺译自动回落英文。
  4. 发包位宽按 locale 后的字节长度重新计算（group name 8 bits、商品/条目标题 10 bits、描述 13 bits），中文变长不影响协议。
- 翻译口径：商品标题加 `商城：` 前缀（对应英文 `Shop: `）；条目标题保留原 `|cffXXXXXX…|r` 品质颜色码；`\n` 换行保留（如「36 格背包\n箱底正在漏水，漏出的竟是眼泪……」）；entry 里 6 段长描述（推广特惠、直升 90 级、改名、阵营转换、种族转换、外观定制）按语义整段翻译。

---

## 6. 启动验收

1. 启动 authserver、worldserver。
2. `MOP\log\Server.log` 里应出现（数字对应当前 07+08 数据；若是旧 E 数据则是 169/169/169/12/12/170/170）：
   ```
   Loading Battle Pay store data...
   >> Loaded 335 Battle Pay store products in ... ms
   >> Loaded 335 Battle Pay store products locale strings in ... ms
   >> Loaded 335 Battle Pay store product items in ... ms
   >> Loaded 14 Battle Pay store groups in ... ms
   >> Loaded 14 Battle Pay store groups locale strings in ... ms
   >> Loaded 336 Battle Pay store entries in ... ms
   >> Loaded 336 Battle Pay store entries locale strings in ... ms
   ```
   如果哪一行数字小于上表，说明那条记录没过加载器校验，用 `grep`/搜索同文件里的 `sql.sql` 错误行（`BattlePayMgr` 会打印 `... skipped!`）。
3. 用 zhCN 客户端进游戏打开商城：
   - 左侧 14 个中文分组：特惠促销 / 坐骑 / 背包 / 宠物 / 武器 / 护甲 / 增强 / 玩具 / 金币 / 代币和货币 / 游戏服务 / 传家宝 / 魔古山-英雄 / 恐惧之心-普通
   - 其中「武器 / 护甲 / 玩具 / 传家宝」4 组在源数据里没有条目（空组，正常）；武器、护甲类装备都在最后两个团本组（魔古山-英雄 83 件、恐惧之心-普通 86 件，全部为 502/496/489 物品等级的紫色装备）
   - 中间商品列表显示中文名 + 中文描述，右侧详情页中文，价格「战网点数」
   - 购买：聊天栏出现 `Battle Pay balance: 5.00 points` → 扣点后 `2.00 points`，邮件/背包收到物品

---

## 7. 排障记录（2026-12-29 实操）

### 7.1 商城显示「暂无可用物品 / 请稍候再确认」

- 现象：聊天栏有 `Battle Pay balance: 5.00 points`（说明服务端有发包），但左侧无分组、中间空白。
- 排查手段：
  1. 在 `MOP` 放一个空文件 `packetlogserver.active` 开启抓包（`packetlogserver.exe` 已随 TOOLS 编出），抓完 **删掉该文件**；日志在 `MOP\PacketLogs\session_*.pktlog`。
  2. 用 `tools/decode_1abf.py` 解码 SMSG `0x1ABF`（商品列表响应）。当时抓到的包 993 字节，解出 5 entries / 5 products / 3 groups，结构自洽，但商品 `choiceType=0、flags=0`。
  3. 对照 E 的 SQL：`choiceType=1、flags=47`。
- 根因：`battle_pay_product` 的 `choiceType/flags` 为 0 → 客户端不展示该商品 → 分组无可见条目 → `GetProductGroups()=0` → UI 显示空。
- 修复：`UPDATE battle_pay_product SET choiceType=1, flags=47;`（05 数据里已经自带，无需再改）。

### 7.2 分组不显示

- `BattlePayMgr` 有 `MAX_BATTLE_PAY_GROUP_NAME_SIZE = 16` 的组名长度检查，超长分组会被跳过。
- E 原始第 10 组 `Tokens and currency`（19 字符）必须改名，已改为 `Tokens and Coins`（16 字符）。

### 7.3 中文没生效

按第 5 节四条逐项核对：`account.locale` 是否 4、`Locale` 列是否精确 `zhCN`、`Server.log` 是否 Loaded 12/169/170 locale strings、locale 的 ID 是否与商品/条目 ID 对应（是否被 03 覆盖过商品表）。

### 7.4 已知数据瑕疵（沿用 E 原数据，未改）

- `battle_pay_entry` 的 id 108–124 标题与 productId 错位一位（例：entry 108 标题 `Dragon Kite`（龙风筝），绑的 product 108 却是 `Mini Thor`（迷你托尔）；entry 124 标题 `Mini Thor` 绑 product 124 `Golden Pig Coin`）。汉化按每条自身标题翻译；要修需改 `productId` 或标题。
- `battle_pay_entry` 没有 id 83（共 170 条，id 1..171 缺 83）；`battle_pay_product` 缺 id 5、6（共 169 条，id 1..171 缺 5 和 6）。
- E 的英文原文本身有些非官方写法（例如 `Foror's Crate of Endless Resist Gear Storage`、截断的 `Vanq` / `Vanquis`），中文按语义与国服习惯译，未逐字直译。

### 7.5 未验证 / 待后续

- 服务类商品（Gold、Tokens and Coins、Gaming Services、Promotion）的**实际发放脚本**未移植（见第 3 节）。
- 本次重启 worldserver 后汉化效果需在游戏内确认（当时 MySQL 已关、worldserver 未启动，所以只做了库内校验与源码核对）。

---

## 8. 如果换新版 E 源数据，如何重新生成汉化

1. 装好 MySQL 后导出英文快照：`tools/dump_bp_en.py`（读 world 表 → 写 `bp_en_dump.json`，顶部 `WS` 常量改成当前工作目录）。
2. 改 `tools/bp_locale_zh.py` 里的 `GROUP_ZH / NAME_ZH / DESC_ZH` 字典（缺翻译会直接报错并列出 id）。
3. `tools/bp_make_locale_sql.py` 生成 SQL，自动校验：ID 全覆盖、颜色码保留、换行数一致、列字符数/字节数上限（group ≤ 16 字 & < 256 B；product title ≤ 55 字 & < 1024 B；desc ≤ 500 字 & < 8192 B）。
4. 写库后跑 `tools/bp_verify_locale.py` 回读校验（行数、颜色码、换行、是否残留纯英文）。
5. 换 E 的自定义道具：`tools/convert_service_items.py`（从 E 的 `battle_pay_service_items.sql` 转成 SF 的 `item_template` 列序 → `06_world_item_template_custom_21.sql`）；`tools/bp_import_world.sql` 是当初从临时库 `bp_e_tmp` 搬 4 张表的记录，供参考。

> 工具脚本里的 `WS`/`SRC` 路径写死了 2026-12-29 那次会话的工作区/仓库绝对路径，复用前改掉常量即可。

---

## 9. 2026-12-29 当天操作时间线（备查）

1. 编译 SkyFire_548（VS2026/MSVC 19.51 + Boost 1.91 + OpenSSL 4.1.1 + MySQL 8.4），产物 `build\bin\Release`。
2. 排查 BattlePay 商城空白：`SMSG 0x1ABF` 抓包解码 → `choiceType/flags=0` → `UPDATE battle_pay_product SET choiceType=1, flags=47;` → 商城可打开、扣点成功（聊天栏 5.00 → 2.00 → 2.00 points）。
3. 导入 E 的 pandaria_5.4.8 商城数据到新库：建临时库 `bp_e_tmp` 装 E 四个 SQL → 统计 12/169/169/170 → 备份 4 张原表（`backup/backup_world_battlepay_seed_20261229.sql`）→ 扩展组名列宽、改名、搬表 → 转换并导入 21 个自定义道具 → 删临时库。
4. 汉化：导出英文 → 写 zhCN 译文 → 生成 `04_world_battlepay_locale_zhCN.sql` 并入库（12/169/170 行，全部校验通过）。
5. 整理本手册与 PORTING 目录。
6. 换用 `world_MOP.sql` 的完整商城数据（见第 10 节）：备份 E 数据 → 生成并入库 `07` + `08` → 校验通过。

---

## 10. 2026-12-29 二次移植：`world_MOP.sql` 完整商城数据（当前在用）

### 10.1 源数据概况

- 文件：`G:\WOW Sever\548_MOP\world_MOP.sql`（655 MB，Navicat 导出，230 张表；每行一条 INSERT）。
- 其中与商城相关的表：`battle_pay_group`(14)、`battle_pay_group_locale`(14)、`battle_pay_product`(335)、`battle_pay_product_items`(335)、`battle_pay_entry`(336)、`battle_pay_entry_locale`(335，全是 zhCN 行)、`battle_pay_product_locale`(0，空表)。
- 另有两张**不需要移植**的表：`battle_pay_boost_items`(521 行)、`locales_battle_pay_product`(TC 旧式单行多语言表) —— SF 源码里没有引用（已 grep 确认）。
- world_MOP 的 `battle_pay_*` 表结构与 SF 的 7 张表一致（同源），所以列顺序直接对应；`battle_pay_group_locale.Name` 等字段长度也无冲突。
- 全部 335 个 `itemId` 都在 SF `item_template` 里存在（含 21 个自定义道具 110001–110019/110100/110101，由 `06_world_item_template_custom_21.sql` 提供），无需再从 world_MOP 导 `item_template`。

### 10.2 数据布局（分组 / 条目数）

| id | 英文名 | 中文名（08） | 类型 | 条目数 | 内容 |
|---|---|---|---|---|---|
| 1 | Featured | 特惠促销 | 1 (single) | 1 | Promotion 推广特惠（product 83，type=2） |
| 2 | Mounts | 坐骑 | 0 | 76 | 地面/飞行坐骑、促销坐骑 |
| 3 | Bags | 背包 | 0 | 18 | 36 格到 12 格各类背包 |
| 4 | Pets | 宠物 | 0 | 48 | 促销宠物 |
| 5 | Weapons | 武器 | 0 | 0 | **空组**（源数据即无条目） |
| 6 | Armor | 护甲 | 0 | 0 | **空组** |
| 7 | `Reinforcements `（带尾空格） | 增强 | 0 | 2 | 远古知识药剂、净化药水 |
| 8 | Toys | 玩具 | 0 | 0 | **空组** |
| 9 | Gold | 金币 | 0 | 6 | 1,000 ~ 150,000 金币 |
| 10 | `Tokens and curre`（源表 varchar16 截断） | 代币和货币 | 0 | 8 | WoW Token ×4 + 荣誉/正义/勇气/征服点数 ×4 |
| 11 | Gaming Services | 游戏服务 | 0 | 8 | Promotion、专业提升×2、直升90、改名/转阵营/转种族/改外观 |
| 12 | Family Heirlooms | 传家宝 | 0 | 0 | **空组** |
| 13 | Mogushan-HM | 魔古山-英雄 | 0 | 83 | 502 装等史诗武器/护甲（item 87012–89942 段） |
| 14 | Heart of Fear-NM | 恐惧之心-普通 | 0 | 86 | 489/496 装等史诗装备（item 86043–90738 段） |

- ID 沿用源 dump（**稀疏**）：product/entry 的 id 在 1..387 间有缺号（如缺 5–12、85、94–99、183–…），`battle_pay_product_items.id` 与 productId 同号；`battle_pay_entry` 336 条里有 1 个商品（83）被 2 个条目（entry 1/2）共用。
- `battle_pay_product`: choiceType 全 1；flags 47×334 + 975×1（83 号 Promotion：type=2、flags=975、price=235、discount=25）；其余 discount 为 0/5/20/25/50/55/80。

### 10.3 对源数据的清洗 / 修正（07 文件里已生效）

1. **分组 13 的 83 条英文标题丢空格**：源 `battle_pay_entry.title` 是 `DaggeroftheSevenStars` / `Gara'kal,FistoftheSpiritbinder` 这种连写 → 用对应 `battle_pay_product.title` 去掉 `Shop: ` 恢复成 `Dagger of the Seven Stars`（只改这条基础英文标题；zhCN 标题见 10.4）。
2. **颜色码补 `|r`**：源数据 160 条带 `|cffXXXXXX` 的标题（基础表 160 条 + locale 里 131 条）全部没有结尾 `|r` → 07 的基础标题统一补 `|r`，08 的译文也都带 `|r`（避免颜色串到后面的价格等文字）。
3. **`battle_pay_entry_locale` id 92 源行损坏**：description 字段是 `|cff0070dd次要专业技能提升|r', '赋予你...`（把标题和引号拼进了描述）→ 该条按 itemId 命中旧 E 译文（165 条之一）覆盖成正常描述。
4. **商品 382（Magic Rooster Egg，20 点 −20%）发货物品错配**：源 `battle_pay_product_items` 写的是 `(382, 29344, 1, 382)`，而 29344 是 `Haramad's Linked Chain Pantaloons`（一条锁甲裤子）→ 按商品名改为 **46778**（`Magic Rooster Egg`，class 15 坐骑、spell 55884，与 49290 同物；zhCN 物品名「魔法鸡蛋」）。不改的话买公鸡蛋发裤子。商品牌面 `displayId=29344` 保持源值未动（只可能影响详情预览，不影响发货）。
5. 源自带的 `battle_pay_entry_locale`（335 条）/`group_locale`（14 条）只是半成品（entry 里 335 条只有 57 条是真中文，其余照抄英文；`product_locale` 是空表）→ 不直接用，按 10.4 全量重做。

### 10.4 zhCN 汉化策略（08 文件：14 + 335 + 336 行）

- **group_locale（14）**：用 world_MOP.sql 自带的 14 条中文分组名（特惠促销/坐骑/背包/宠物/武器/护甲/增强/玩具/金币/代币和货币/游戏服务/传家宝/魔古山-英雄/恐惧之心-普通）。
- **entry_locale（336）**，三路来源：
  1. **165 条复用旧 E 译文**：itemId 与上一版 E 数据相同的条目，直接用 `04` 里已人工汉化并验收过的标题+描述（坐骑/背包/宠物/代币/金币/游戏服务/强化等，风格与之前线上一致）。
  2. **169 条装备（组 13/14）自动生成**：标题 `|cffa335ee` + world_MOP.sql `locales_item` 表里的官方 zhCN 物品名 + `|r`（例：`|cffa335ee七星短匕|r`、`|cffa335ee玉质盗匪俑|r`）；描述按源 `Item level 502/496/489` 写成 `物品等级 502/496/489`（169 件全为史诗品质 4）。
  3. **2 条单独补译**：382 `|cffa335ee魔法鸡蛋|r` + `特惠促销陆行坐骑`；387 `净化药水` + `促销`。
- **product_locale（335）**：源表为空，按商品对应条目的译文全量补齐；标题统一 `商城：…`（去掉颜色码，如 `商城：七星短匕`），与旧 04 版口径一致；长描述（推广/直升/服务类）与条目描述一致。

### 10.5 执行记录与验收结果（2026-12-29）

1. 备份旧 E 集 7 张表：`mysqldump ... world battle_pay_* > PORTING/backup/backup_world_battlepay_E_20261229.sql`（103 KB）。
2. 生成 `07_world_battlepay_worldmop_data.sql`（69.7 KB）、`08_world_battlepay_worldmop_locale_zhCN.sql`（48.5 KB），放入 `sql\custom\battlepay\`。
3. 入库：
   ```
   mysql ... --default-character-set=utf8mb4 world -e "source 07_world_battlepay_worldmop_data.sql"
   mysql ... --default-character-set=utf8mb4 world -e "source 08_world_battlepay_worldmop_locale_zhCN.sql"
   ```
   两次 exit=0、无报错。
4. 入库后实测：行数 `group 14 / group_locale 14 / product 335 / product_locale 335 / product_items 335 / entry 336 / entry_locale 336`；第 3 节验收 SQL 全部通过（孤儿引用 0、超长 0、discount/banner/group type 越界 0、335 个 itemId 全存在、locale 全非空且含中文）。
5. 重启 worldserver 后按第 6 节日志数字（335/335/335/14/14/336/336）验收。

### 10.6 回滚到 E 数据（如需）

```
mysql ... --default-character-set=utf8mb4 world -e "source PORTING/backup/backup_world_battlepay_E_20261229.sql"
```
（或重跑 `05` + `04`；`02` 的 DDL 和 `06` 的自定义道具两套共用，无需动。）

### 10.7 再次换新 dump / 重新生成（流程）

```
cd 'G:\WOW Sever\548_MOP\20261228\SkyFire_548\sql\custom\battlepay\PORTING\tools\mop_shop'
python prepare_worldmop_shop_data.py "G:\WOW Sever\548_MOP\world_MOP.sql"   # 出 mop_shop_dump.json / mop_item_zhcn.json / old_e_map.json
python gen_worldmop_shop_sql.py                                             # 直接写 ..\..\..\07_*.sql 与 08_*.sql
```

- 第 2 步会打印 `stat / counts / max bytes` 并自检加载器约束，出现 `validation: OK` 才算通过；若新 dump 有新的错配商品或新装备组：改脚本顶部 `ITEM_FIXES` / `MANUAL_ENTRY` / `MANUAL_PRODUCT`，以及 `gid in (13, 14)` 的组号判断；`old_e_map.json` 负责“同 itemId 复用旧译文”，新 item 自动走 `locales_item` 官方名或报错提示补译。
- 只要这两个脚本 + 3 个 JSON 还在，就不必重新翻 655MB 的 world_MOP.sql 找表：JSON 就是源数据的快照（`mop_shop_dump.json` 92 KB 含 7 张表全部行，`mop_item_zhcn.json` 25 KB 含 332 条 zhCN 物品名，`old_e_map.json` 44 KB 含 169 条旧 E 译文）。