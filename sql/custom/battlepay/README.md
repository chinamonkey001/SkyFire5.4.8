# Battle Pay (in-game shop) - SkyFire_548 port

Ported from pandaria_5.4.8 (TrinityCore 5.4.8 fork) and adapted to SkyFire_548 (BattlePayMgr + handlers only;
character boost stays on SkyFire's own Boost system, ServiceBoost/premium are not part of this phase).

## Source changes

- `src/server/game/BattlePay/BattlePayMgr.{h,cpp}` - store data loading and packet sending
- `src/server/game/Handlers/BattlePayHandler.cpp` - CMSG_BATTLE_PAY_GET_PRODUCT_LIST / START_PURCHASE / GET_PURCHASE_LIST / CONFIRM_PURCHASE_RESPONSE
- `Opcodes.h/.cpp` - missing BattlePay opcodes registered (5.4.8 build 18414 opcode ids)
- `WorldSession`, `World`, `AuthHandler`, `CharacterHandler`, `Player`, `LoginDatabase` - wiring and points
- `worldserver.conf.dist` - `BattlePay.StoreEnabled`, `BattlePay.Currency`

## Database (apply once, manually - NOT part of official sql/updates)

```sql
mysql -u root -p123456 auth < sql/custom/battlepay/01_auth_account_points.sql
mysql -u root -p123456 world < sql/custom/battlepay/02_world_battlepay_tables.sql
mysql -u root -p123456 world < sql/custom/battlepay/03_world_battlepay_seed.sql
```

## Enable

`worldserver.conf`:

```ini
BattlePay.StoreEnabled = 1
BattlePay.Currency = 16
```

## Give points to an account (1 point = 10000 units)

```sql
-- e.g. 5.00 points
UPDATE auth.account SET dp = 50000 WHERE username = 'YOUR_ACCOUNT';
```

Purchases log to `auth.battlepay_log`.
