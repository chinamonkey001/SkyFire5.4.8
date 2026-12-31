USE world;
ALTER TABLE battle_pay_group MODIFY COLUMN name varchar(32) NOT NULL;
TRUNCATE TABLE battle_pay_group;
INSERT INTO battle_pay_group (id, idx, name, icon, type) SELECT id, idx, name, icon, type FROM bp_e_tmp.battle_pay_group;
UPDATE battle_pay_group SET name='Tokens and Coins' WHERE id=10;
TRUNCATE TABLE battle_pay_product;
INSERT INTO battle_pay_product (id, title, description, icon, price, discount, displayId, type, choiceType, flags, flagsInfo)
SELECT id, title, description, icon, price, discount, displayId, type, choiceType, flags, flagsInfo FROM bp_e_tmp.battle_pay_product;
TRUNCATE TABLE battle_pay_product_items;
INSERT INTO battle_pay_product_items (id, itemId, count, productId) SELECT id, itemId, count, productId FROM bp_e_tmp.battle_pay_product_items;
TRUNCATE TABLE battle_pay_entry;
INSERT INTO battle_pay_entry (id, productId, groupId, idx, title, description, icon, displayId, banner, flags)
SELECT id, productId, groupId, idx, title, description, icon, displayId, banner, flags FROM bp_e_tmp.battle_pay_entry;
