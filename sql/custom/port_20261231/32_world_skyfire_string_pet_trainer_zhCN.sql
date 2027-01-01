-- SkyFire_548 hardcoded script text localization (zhCN): npc_pet_trainer gossip options
-- content_default = English, content_loc4 = Simplified Chinese (matches gossip_menu_option 4783 wording)
SET NAMES utf8mb4;

INSERT INTO `skyfire_string` (`entry`, `content_default`, `content_loc4`) VALUES
  (20101, 'How do I train my pet?', '我要如何训练宠物？'),
  (20102, 'I wish to untrain my pet.', '我想要让宠物遗忘技能。'),
  (20103, 'Yes, please do.', '是的，请吧。')
ON DUPLICATE KEY UPDATE `content_default` = VALUES(`content_default`), `content_loc4` = VALUES(`content_loc4`);
