# BattlePay 移植 - 改动文件清单

- 仓库：`G:\WOW Sever\548_MOP\20261228\SkyFire_548`
- 分支：`feature/port-trinity-systems`
- 源码提交：`dec00f6f578fce6bad1bfc1fc364c8292fe3792f` — *Port Battle Pay (in-game shop) from pandaria_5.4.8*（2026-12-29 14:51:55 +0800）
- 完整补丁：同目录 `0001-Port-Battle-Pay-in-game-shop-from-pandaria_5.4.8.patch`（`git am` 可直接应用）
- 提交后追加、尚未入 git 的文件：`../04_world_battlepay_locale_zhCN.sql`（zhCN 语言包）、`PORTING/` 下全部文件

---

## 一、新增源码文件（2 个，共 +1363 行）

| 文件 | 行数 | 作用 |
|---|---|---|
| `src/server/game/BattlePay/BattlePayMgr.h` | +305 | 商城管理器 `BattlePayMgr` 声明 + 单例 `sBattlePayMgr`；商品/分组/条目/本地化结构体；`LoadFromDb()`、`Update(diff)`、`SetEnableState/IsStoreEnabled`、`SetStoreCurrency/GetStoreCurrency`、各 Send 函数。常量：`MAX_BATTLE_PAY_GROUP_NAME_SIZE = 16`、`BATTLE_PAY_CURRENCY_PRECISION = 10000` 等 |
| `src/server/game/BattlePay/BattlePayMgr.cpp` | +1058 | 读 `battle_pay_group / battle_pay_product / battle_pay_product_items / battle_pay_entry / battle_pay_*_locale`；发 `SMSG_BATTLE_PAY_GET_PRODUCT_LIST_RESPONSE (0x1ABF)`、商品详情、购买列表；购买流程（`START_PURCHASE` / `CONFIRM_PURCHASE_RESPONSE`：校验点数→扣 `account.dp`→发物品邮件/入包→写 `auth.battlepay_log`→回包）；`LoadProductLocalesFromDb / LoadGroupLocalesFromDb / LoadEntryLocalesFromDb` 三张 locale 表加载 |

## 二、修改的源码 / 配置（15 个）

| 文件 | 改动量 | 改动点 |
|---|---|---|
| `src/server/game/CMakeLists.txt` | +4 | `GLOB_RECURSE BattlePay/*.cpp *.h` 加入 game 目标 + include 目录 |
| `src/server/game/Server/Protocol/Opcodes.h` | +13 | 补齐 5.4.8(18414) 缺失 opcode 枚举：CMSG `BATTLE_PAY_ACK_FAILED_RESPONSE / DISTRIBUTION_ASSIGN_TO_TARGET / START_VAS_PURCHASE`，SMSG `BATTLE_PAY_ACK_FAILED / CONFIRM_PURCHASE / DELIVERY_ENDED / DELIVERY_STARTED / GET_DISTRIBUTION_LIST_RESPONSE / GET_PRODUCT_LIST_RESPONSE / GET_PURCHASE_LIST_RESPONSE / PURCHASE_UPDATE / START_DISTRIBUTION_ASSIGN_TO_TARGET_RESPONSE / START_PURCHASE_RESPONSE` |
| `src/server/game/Server/Protocol/Opcodes.cpp` | +19/-4 | 4 个 CMSG 从 `STATUS_UNHANDLED + Handle_NULL` 改为 `STATUS_AUTHED` 并挂上 handler；注册 11 个 SMSG（0x103E/0x14E3/0x020B/0x1E32/0x043F/**0x1ABF**/0x023A/0x14E2/0x08AF/0x0612） |
| `src/server/game/Handlers/BattlePayHandler.cpp` | +77 | 4 个处理函数：`HandleBattlePayGetProductList`、`HandleBattlePayGetPurchaseList`、`HandleBattlePayStartPurchase`、`HandleBattlePayConfirmPurchaseResponse`（原有 `HandleBattlePayCharBoost` 保留给 SkyFire 自带 Boost 系统） |
| `src/server/game/Handlers/AuthHandler.cpp` | +5/-1 | 登录回包里的货币字段 `uint32(0)` 改为 `uint32(sBattlePayMgr->GetStoreCurrency())`，并 `#include "BattlePayMgr.h"` |
| `src/server/game/Handlers/CharacterHandler.cpp` | +3/-1 | 进世界 feature 状态里的 ingame shop 开关由硬编码 `1` 改为 `sBattlePayMgr->IsStoreEnabled()`，include BattlePayMgr.h |
| `src/server/game/World/World.cpp` | +11 | ① `AddSession_` 调 `sBattlePayMgr->SendBattlePayDistributionList(s)`；② `LoadConfigSettings` 读 `BattlePay.StoreEnabled` / `BattlePay.Currency` 并下发到 mgr；③ `SetInitialWorldSettings` 调 `sBattlePayMgr->LoadFromDb()`（日志前有 `Loading Battle Pay store data...`）；④ `Update` 调 `sBattlePayMgr->Update(diff)` |
| `src/server/game/World/World.h` | +2 | `WorldBoolConfigs::CONFIG_BATTLE_PAY_STORE_ENABLED`、`WorldIntConfigs::CONFIG_BATTLE_PAY_CURRENCY` |
| `src/server/game/Server/WorldSession.h` | +6 | 声明 4 个 `HandleBattlePay*` |
| `src/server/game/Server/WorldSession.cpp` | +2 | include BattlePayMgr.h；`WorldSession::Update` 里调 `sBattlePayMgr->Update(diff)` |
| `src/server/game/Entities/Player/Player.h` | +5 | 声明 `GetDonatePoints()` / `DeleteDonatePointsCount(uint64)` / `AddDonatePointsCount(uint64)` |
| `src/server/game/Entities/Player/Player.cpp` | +29 | 上述 3 函数实现：`SELECT dp FROM account WHERE id=?`、`UPDATE account SET dp = dp ± ? WHERE id=?` |
| `src/server/shared/Database/Implementation/LoginDatabase.h` | +5 | 3 条 prepared statement 枚举：`LOGIN_SEL_BATTLEPAY_DONATE_POINTS / LOGIN_UPD_BATTLEPAY_INCREMENT_DONATE_POINTS / LOGIN_UPD_BATTLEPAY_DECREMENT_DONATE_POINTS` |
| `src/server/shared/Database/Implementation/LoginDatabase.cpp` | +5 | 对应 3 条 PrepareStatement（SELECT dp / dp+? / dp-?） |
| `src/server/worldserver/worldserver.conf.dist` | +21 | 新增配置段：`BattlePay.StoreEnabled = 0`（默认关）、`BattlePay.Currency = 16` |

## 三、提交内新增的 SQL / 文档（4 个）

| 文件 | 说明 |
|---|---|
| `sql/custom/battlepay/01_auth_account_points.sql` | auth 库：`account.dp` 列（int unsigned，1 点 = 10000，精度见 `BATTLE_PAY_CURRENCY_PRECISION`）+ `battlepay_log` 购买记录表 |
| `sql/custom/battlepay/02_world_battlepay_tables.sql` | world 库 7 张表 DDL：`battle_pay_product`、`battle_pay_product_locale`、`battle_pay_product_items`、`battle_pay_group`、`battle_pay_group_locale`、`battle_pay_entry`、`battle_pay_entry_locale` |
| `sql/custom/battlepay/03_world_battlepay_seed.sql` | 原始样例数据（5 商品 3 分组，仅首次冒烟用；**正式数据请用 PORTING/05**，二者互斥） |
| `sql/custom/battlepay/README.md` | 原移植 README（数据库应用顺序、启用配置、给账号充点示例） |

## 四、本次追加保存的移植资料（未入 git，位于 `sql\custom\battlepay\` 与 `PORTING\`）

| 文件 | 说明 |
|---|---|
| `04_world_battlepay_locale_zhCN.sql` | zhCN 语言包：12 分组名 + 169 商品标题/描述 + 170 条目标题（含颜色码）/描述，Locale 精确 `'zhCN'` |
| `PORTING/README.md` | 本移植手册（步骤、验收、排障） |
| `PORTING/MODIFIED_FILES.md` | 本文件：改动文件清单 |
| `PORTING/0001-Port-Battle-Pay-in-game-shop-from-pandaria_5.4.8.patch` | 源码补丁（21 文件，+1729/−7） |
| `PORTING/05_world_battlepay_full_data.sql` | 正式商城数据快照：12 分组 / 169 商品 / 169 商品道具 / 170 条目（E 源 SQL + 组名加宽 + 组 10 改名） |
| `PORTING/06_world_item_template_custom_21.sql` | 21 个自定义道具（110001–110019、110100、110101）的 `item_template` 行（按 SF 138 列转换） |
| `PORTING/tools/*` | 数据导出/转换/语言包生成/回读校验/抓包解码脚本 + `bp_en_dump.json`（英文快照） |
| `PORTING/backup/*.sql` | 覆盖前备份：原始 5 商品种子备份、空 locale 表备份 |

## 五、部署 / 运行环境侧需要同步的东西（不在 git 里）

- 编译产物 `build\bin\Release\worldserver.exe`（以及同目录 dll：`libmysql.dll`、`libcrypto-4-x64.dll`、`libssl-4-x64.dll` 等）复制到运行目录 `G:\WOW Sever\548_MOP\20261228\MOP`
- `MOP\worldserver.conf`：`BattlePay.StoreEnabled = 1`、`BattlePay.Currency = 3`（2026-12-29 实测值；dist 默认 16）