-- SkyFire_548 BattlePay world_MOP 数据集（07 + 08）入库后校验
-- 用法：mysql -uroot -p123456 --default-character-set=utf8mb4 --batch world < verify_worldmop_shop.sql

-- 1) 行数：期望 14 / 14 / 335 / 335 / 335 / 336 / 336
SELECT 'group' AS tbl, COUNT(*) AS n FROM battle_pay_group
UNION ALL SELECT 'group_locale', COUNT(*) FROM battle_pay_group_locale
UNION ALL SELECT 'product', COUNT(*) FROM battle_pay_product
UNION ALL SELECT 'product_locale', COUNT(*) FROM battle_pay_product_locale
UNION ALL SELECT 'product_items', COUNT(*) FROM battle_pay_product_items
UNION ALL SELECT 'entry', COUNT(*) FROM battle_pay_entry
UNION ALL SELECT 'entry_locale', COUNT(*) FROM battle_pay_entry_locale;

-- 2) 分组条目数：1:1 / 2:76 / 3:18 / 4:48 / 7:2 / 9:6 / 10:8 / 11:8 / 13:83 / 14:86
SELECT groupId, COUNT(*) AS entries FROM battle_pay_entry GROUP BY groupId ORDER BY groupId;

-- 3) 加载器约束与引用完整性：下列 n 全部应为 0
SELECT 'product title >55 chars' AS chk, COUNT(*) AS n FROM battle_pay_product WHERE CHAR_LENGTH(title) > 55
UNION ALL SELECT 'product desc >500 chars', COUNT(*) FROM battle_pay_product WHERE CHAR_LENGTH(description) > 500
UNION ALL SELECT 'product discount >99', COUNT(*) FROM battle_pay_product WHERE discount > 99
UNION ALL SELECT 'group name >16 chars', COUNT(*) FROM battle_pay_group WHERE CHAR_LENGTH(name) > 16
UNION ALL SELECT 'group type >=2', COUNT(*) FROM battle_pay_group WHERE type >= 2
UNION ALL SELECT 'entry banner >=4', COUNT(*) FROM battle_pay_entry WHERE banner >= 4
UNION ALL SELECT 'entry orphan product', COUNT(*) FROM battle_pay_entry e LEFT JOIN battle_pay_product p ON p.id = e.productId WHERE p.id IS NULL
UNION ALL SELECT 'entry orphan group', COUNT(*) FROM battle_pay_entry e LEFT JOIN battle_pay_group g ON g.id = e.groupId WHERE g.id IS NULL
UNION ALL SELECT 'product_items orphan product', COUNT(*) FROM battle_pay_product_items i LEFT JOIN battle_pay_product p ON p.id = i.productId WHERE p.id IS NULL
UNION ALL SELECT 'product_items missing item_template', COUNT(*) FROM battle_pay_product_items i LEFT JOIN item_template it ON it.entry = i.itemId WHERE i.itemId <> 0 AND it.entry IS NULL
UNION ALL SELECT 'entry_locale orphan', COUNT(*) FROM battle_pay_entry_locale l LEFT JOIN battle_pay_entry e ON e.id = l.ID WHERE e.id IS NULL
UNION ALL SELECT 'product_locale orphan', COUNT(*) FROM battle_pay_product_locale l LEFT JOIN battle_pay_product p ON p.id = l.ID WHERE p.id IS NULL
UNION ALL SELECT 'group_locale orphan', COUNT(*) FROM battle_pay_group_locale l LEFT JOIN battle_pay_group g ON g.id = l.ID WHERE g.id IS NULL
UNION ALL SELECT 'entry_locale empty', COUNT(*) FROM battle_pay_entry_locale WHERE Title = '' OR Description = ''
UNION ALL SELECT 'product_locale empty', COUNT(*) FROM battle_pay_product_locale WHERE Title = '' OR Description = ''
UNION ALL SELECT 'entry_locale no CJK', COUNT(*) FROM battle_pay_entry_locale WHERE Title NOT REGEXP '[一-龥]' AND Description NOT REGEXP '[一-龥]'
UNION ALL SELECT 'product_locale title no CJK', COUNT(*) FROM battle_pay_product_locale WHERE Title NOT REGEXP '[一-龥]';

-- 4) 21 个自定义道具：期望 21
SELECT COUNT(*) AS custom_items FROM item_template WHERE entry IN (110001,110002,110003,110004,110005,110006,110007,110008,110009,110010,110011,110012,110013,110014,110015,110016,110017,110018,110019,110100,110101);