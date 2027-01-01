/*
* This file is part of Project SkyFire https://www.projectskyfire.org.
* See LICENSE.md file for Copyright information
*
* Battle Pay (in-game shop) manager.
* Ported from pandaria_5.4.8 (TrinityCore 5.4.8 fork) and adapted to SkyFire 5.4.8.
*/

#include "BattlePayMgr.h"
#include "Common.h"
#include "DatabaseEnv.h"
#include "Language.h"
#include "Log.h"
#include "ObjectMgr.h"
#include "WorldPacket.h"
#include "WorldSession.h"
#include "Player.h"
#include "Chat.h"
#include "Item.h"
#include "Mail.h"
#include "World.h"
#include "Timer.h"

enum BattlePayLocalizedString : int32
{
    LANG_BATTLEPAY_BALANCE          = 20078,
    LANG_BATTLEPAY_NOT_ENOUGH_POINTS = 20079,
};

BattlePayMgr::BattlePayMgr() : m_enabled(false), m_currency(BATTLE_PAY_CURRENCY_BETA)
{
    m_purchase = new PurchaseInfo();
}

BattlePayMgr::~BattlePayMgr()
{
    for (auto&& product : m_productStore)
        delete product;

    for (auto&& group : m_groupStore)
        delete group;

    for (auto&& entry : m_shopEntryStore)
        delete entry;

    m_productStore.clear();
    m_groupStore.clear();
    m_shopEntryStore.clear();

    delete m_purchase;
}

void BattlePayMgr::LoadFromDb()
{
    LoadProductsFromDb();
    LoadProductLocalesFromDb();
    LoadProductItemsFromDb();
    LoadGroupsFromDb();
    LoadGroupLocalesFromDb();
    LoadEntriesFromDb();
    LoadEntryLocalesFromDb();
}

void BattlePayMgr::LoadProductsFromDb()
{
    uint32 oldMSTime = getMSTime();

    for (auto&& product : m_productStore)
        delete product;
    m_productStore.clear();

    QueryResult result = WorldDatabase.Query("SELECT id, title, description, icon, price, discount, displayId, type, choiceType, flags, flagsInfo FROM battle_pay_product ORDER BY id ASC");

    if (!result)
    {
        SF_LOG_INFO("sql.sql", ">> Loaded 0 Battle Pay store products, table `battle_pay_product` is empty!");
        return;
    }

    uint32 count = 0;

    do
    {
        Field* fields = result->Fetch();

        uint32 id               = fields[0].GetUInt32();
        std::string title       = fields[1].GetString();
        std::string description = fields[2].GetString();
        uint32 icon             = fields[3].GetUInt32();
        uint64 price            = fields[4].GetUInt64();
        uint32 discount         = fields[5].GetUInt32();
        uint32 displayId        = fields[6].GetUInt32();
        uint8 type              = fields[7].GetUInt8();
        uint8 choiceType        = fields[8].GetUInt8();
        uint32 flags            = fields[9].GetUInt32();
        uint32 flagsInfo        = fields[10].GetUInt32();

        if (GetProductId(id))
        {
            SF_LOG_ERROR("sql.sql", "Product id %u defined in `battle_pay_product` already exists, skipped!", id);
            continue;
        }

        if (title.size() > MAX_BATTLE_PAY_PRODUCT_TITLE_SIZE)
        {
            SF_LOG_ERROR("sql.sql", "Title for product id %u defined in `battle_pay_product` is too large (max %d), skipped!", id, MAX_BATTLE_PAY_PRODUCT_TITLE_SIZE);
            continue;
        }

        if (description.size() > MAX_BATTLE_PAY_PRODUCT_DESCRIPTION_SIZE)
        {
            SF_LOG_ERROR("sql.sql", "Description for product id %u defined in `battle_pay_product` is too large (max %d), skipped!", id, MAX_BATTLE_PAY_PRODUCT_DESCRIPTION_SIZE);
            continue;
        }

        if (discount > 99)
        {
            SF_LOG_ERROR("sql.sql", "Product id %u defined in `battle_pay_product` has too large discount %u (max 99), skipped!", id, discount);
            continue;
        }

        m_productStore.push_back(new BattlePayProduct(id, title, description, icon, price, discount, displayId, type, choiceType, flags, flagsInfo));
        count++;
    } while (result->NextRow());

    SF_LOG_INFO("server.loading", ">> Loaded %u Battle Pay store products in %u ms", count, GetMSTimeDiffToNow(oldMSTime));
}

void BattlePayMgr::LoadProductLocalesFromDb()
{
    uint32 oldMSTime = getMSTime();

    m_productLocalesMap.clear();

    QueryResult result = WorldDatabase.Query("SELECT ID, Locale, Title, Description"
        " FROM battle_pay_product_locale");

    if (!result)
    {
        SF_LOG_INFO("server.loading", ">> Loaded 0 Battle Pay store products locale strings. DB table `battle_pay_product_locale` is empty!");
        return;
    }

    do
    {
        Field* fields = result->Fetch();

        uint32 ID = fields[0].GetUInt32();
        std::string LocaleName = fields[1].GetString();
        std::string Title = fields[2].GetString();
        std::string Description = fields[3].GetString();

        if (!GetProductId(ID))
        {
            SF_LOG_ERROR("sql.sql", "Table `battle_pay_product_locale` (Entry: %u) has locale strings for non-existing Battle Pay product.", ID);
            continue;
        }

        BattlePayProductLocale& data = m_productLocalesMap[ID];
        LocaleConstant locale = GetLocaleByName(LocaleName);

        if (locale == LOCALE_enUS)
            continue;
        ObjectMgr::AddLocaleString(Title, locale, data.Title);
        ObjectMgr::AddLocaleString(Description, locale, data.Description);

    } while (result->NextRow());

    SF_LOG_INFO("server.loading", ">> Loaded %lu Battle Pay store products locale strings in %u ms", (unsigned long)m_productLocalesMap.size(), GetMSTimeDiffToNow(oldMSTime));
}

void BattlePayMgr::LoadProductItemsFromDb()
{
    uint32 oldMSTime = getMSTime();

    m_productItemsMap.clear();

    QueryResult result = WorldDatabase.Query("SELECT id, itemId, count, productId FROM battle_pay_product_items ORDER BY id ASC");

    if (!result)
    {
        SF_LOG_INFO("sql.sql", ">> Loaded 0 Battle Pay store product items, table `battle_pay_product_items` is empty!");
        return;
    }

    uint32 count = 0;

    do
    {
        Field* fields = result->Fetch();

        uint32 id = fields[0].GetUInt32();
        uint32 itemId = fields[1].GetUInt32();
        uint32 itemCount = fields[2].GetUInt32();
        uint32 productId = fields[3].GetUInt32();

        if (!GetProductId(productId))
        {
            SF_LOG_ERROR("sql.sql", "Product id %u defined in `battle_pay_product_items` not exists, skipped!", productId);
            continue;
        }

        if (itemId && !sObjectMgr->GetItemTemplate(itemId))
        {
            SF_LOG_ERROR("sql.sql", "Item id %u for product id %u defined in `battle_pay_product_items` doesn't exist, skipped!", itemId, productId);
            continue;
        }

        m_productItemsMap[productId].push_back(BattlePayProductItem(id, itemId, itemCount));
        count++;
    } while (result->NextRow());

    SF_LOG_INFO("server.loading", ">> Loaded %u Battle Pay store product items in %u ms", count, GetMSTimeDiffToNow(oldMSTime));
}

void BattlePayMgr::LoadGroupsFromDb()
{
    uint32 oldMSTime = getMSTime();

    for (auto&& group : m_groupStore)
        delete group;
    m_groupStore.clear();

    QueryResult result = WorldDatabase.Query("SELECT id, idx, name, icon, type FROM battle_pay_group ORDER BY type ASC");

    if (!result)
    {
        SF_LOG_INFO("sql.sql", ">> Loaded 0 Battle Pay store groups, table `battle_pay_group` is empty!");
        return;
    }

    uint32 count = 0;

    do
    {
        Field* fields = result->Fetch();

        uint32 id        = fields[0].GetUInt32();
        uint32 index     = fields[1].GetUInt32();
        std::string name = fields[2].GetString();
        uint32 icon      = fields[3].GetUInt32();
        uint8 type       = fields[4].GetUInt8();

        if (HasGroupId(id))
        {
            SF_LOG_ERROR("sql.sql", "Group id %u defined in `battle_pay_group` already exists, skipped!", id);
            continue;
        }

        if (HasGroupName(name))
        {
            SF_LOG_ERROR("sql.sql", "Group name %s defined in `battle_pay_group` is invalid because a group of the same name already exists, skipped!", name.c_str());
            continue;
        }

        if (name.size() > MAX_BATTLE_PAY_GROUP_NAME_SIZE)
        {
            SF_LOG_ERROR("sql.sql", "Name for group id %u defined in `battle_pay_group` is too large (max %d), skipped!",
                id, MAX_BATTLE_PAY_GROUP_NAME_SIZE);
            continue;
        }

        if (type >= BATTLE_PAY_GROUP_TYPE_END)
        {
            SF_LOG_ERROR("sql.sql", "Group id %u defined in `battle_pay_group` has invalid group type %u, skipped!", id, type);
            continue;
        }

        m_groupStore.push_back(new BattlePayGroup(id, index, name, icon, type));
        count++;
    } while (result->NextRow());

    SF_LOG_INFO("server.loading", ">> Loaded %u Battle Pay store groups in %u ms", count, GetMSTimeDiffToNow(oldMSTime));
}

void BattlePayMgr::LoadGroupLocalesFromDb()
{
    uint32 oldMSTime = getMSTime();

    m_groupLocalesMap.clear();

    QueryResult result = WorldDatabase.Query("SELECT ID, Locale, Name"
        " FROM battle_pay_group_locale");

    if (!result)
    {
        SF_LOG_INFO("server.loading", ">> Loaded 0 Battle Pay store groups locale strings. DB table `battle_pay_group_locale` is empty!");
        return;
    }

    do
    {
        Field* fields = result->Fetch();

        uint32 ID = fields[0].GetUInt32();
        std::string LocaleName = fields[1].GetString();
        std::string Name = fields[2].GetString();

        if (!HasGroupId(ID))
        {
            SF_LOG_ERROR("sql.sql", "Table `battle_pay_group_locale` (Entry: %u) has locale strings for non-existing Battle Pay group.", ID);
            continue;
        }

        BattlePayGroupLocale& data = m_groupLocalesMap[ID];
        LocaleConstant locale = GetLocaleByName(LocaleName);
        if (locale == LOCALE_enUS)
            continue;

        ObjectMgr::AddLocaleString(Name, locale, data.Name);

    } while (result->NextRow());

    SF_LOG_INFO("server.loading", ">> Loaded %lu Battle Pay store groups locale strings in %u ms", (unsigned long)m_groupLocalesMap.size(), GetMSTimeDiffToNow(oldMSTime));
}

void BattlePayMgr::LoadEntriesFromDb()
{
    uint32 oldMSTime = getMSTime();

    for (auto&& entry : m_shopEntryStore)
        delete entry;
    m_shopEntryStore.clear();

    QueryResult result = WorldDatabase.Query("SELECT id, productId, groupId, idx, title, description, icon, displayId, banner, flags FROM battle_pay_entry ORDER BY id ASC");

    if (!result)
    {
        SF_LOG_INFO("sql.sql", ">> Loaded 0 Battle Pay store entries, table `battle_pay_entry` is empty!");
        return;
    }

    uint32 count = 0;

    do
    {
        Field* fields = result->Fetch();

        uint32 id               = fields[0].GetUInt32();
        uint32 productId        = fields[1].GetUInt32();
        uint32 groupId          = fields[2].GetUInt32();
        int32 index             = fields[3].GetInt32();
        std::string title       = fields[4].GetString();
        std::string description = fields[5].GetString();
        uint32 icon             = fields[6].GetUInt32();
        uint32 displayId        = fields[7].GetUInt32();
        uint8 banner            = fields[8].GetUInt8();
        uint32 flags            = fields[9].GetUInt32();

        if (HasEntryId(id))
        {
            SF_LOG_ERROR("sql.sql", "Entry id %u defined in `battle_pay_entry` already exists, skipped!", id);
            continue;
        }

        if (!HasGroupId(groupId))
        {
            SF_LOG_ERROR("sql.sql", "Group id %u for entry id %u defined in `battle_pay_entry` is invalid because the group doesn't exist, skipped!", groupId, id);
            continue;
        }

        if (!GetProductId(productId))
        {
            SF_LOG_ERROR("sql.sql", "Product id %u for entry id %u defined in `battle_pay_entry` is invalid because the product doesn't exist, skipped!", productId, id);
            continue;
        }

        if (banner >= BATTLE_PAY_BANNER_TYPE_END)
        {
            SF_LOG_ERROR("sql.sql", "Entry id %u defined in `battle_pay_entry` has invalid banner type %u, skipped!", id, banner);
            continue;
        }

        m_shopEntryStore.push_back(new BattlePayShopEntry(id, productId, groupId, index, title, description, icon, displayId, banner, flags));
        count++;
    } while (result->NextRow());

    SF_LOG_INFO("server.loading", ">> Loaded %u Battle Pay store entries in %u ms", count, GetMSTimeDiffToNow(oldMSTime));
}

void BattlePayMgr::LoadEntryLocalesFromDb()
{
    uint32 oldMSTime = getMSTime();

    m_shopEntryLocalesMap.clear();

    QueryResult result = WorldDatabase.Query("SELECT ID, Locale, Title, Description"
        " FROM battle_pay_entry_locale");

    if (!result)
    {
        SF_LOG_INFO("server.loading", ">> Loaded 0 Battle Pay store entries locale strings. DB table `battle_pay_entry_locale` is empty!");
        return;
    }

    do
    {
        Field* fields = result->Fetch();

        uint32 ID = fields[0].GetUInt32();
        std::string LocaleName = fields[1].GetString();
        std::string Title = fields[2].GetString();

        if (!HasEntryId(ID))
        {
            SF_LOG_ERROR("sql.sql", "Table `battle_pay_entry_locale` (Entry: %u) has locale strings for non-existing Battle Pay entry.", ID);
            continue;
        }

        BattlePayShopEntryLocale& data = m_shopEntryLocalesMap[ID];
        LocaleConstant locale = GetLocaleByName(LocaleName);
        if (locale == LOCALE_enUS)
            continue;
        ObjectMgr::AddLocaleString(Title, locale, data.Title);
        ObjectMgr::AddLocaleString(fields[3].GetString(), locale, data.Description);

    } while (result->NextRow());

    SF_LOG_INFO("server.loading", ">> Loaded %lu Battle Pay store entries locale strings in %u ms", (unsigned long)m_shopEntryLocalesMap.size(), GetMSTimeDiffToNow(oldMSTime));
}

BattlePayProduct* BattlePayMgr::GetProductId(uint32 id)
{
    for (auto&& itr : m_productStore)
        if (itr->Id == id)
            return itr;

    return nullptr;
}

bool BattlePayMgr::HasGroupId(uint32 id)
{
    for (auto&& group : m_groupStore)
        if (group->Id == id)
            return true;

    return false;
}

bool BattlePayMgr::HasGroupName(std::string name)
{
    for (auto&& group : m_groupStore)
        if (group->Name == name)
            return true;

    return false;
}

bool BattlePayMgr::HasEntryId(uint32 id)
{
    for (auto&& itemEntry : m_shopEntryStore)
        if (itemEntry->Id == id)
            return true;

    return false;
}

void BattlePayMgr::SendPointsBalance(WorldSession* session)
{
    if (Player* player = session->GetPlayer())
    {
        ChatHandler(player->GetSession()).PSendSysMessage(LANG_BATTLEPAY_BALANCE, double(player->GetDonatePoints()) / BATTLE_PAY_CURRENCY_PRECISION);
    }
}

void BattlePayMgr::UpdatePointsBalance(WorldSession* session, uint64 points)
{
    if (Player* player = session->GetPlayer())
    {
        player->DeleteDonatePointsCount(points);
        ChatHandler(player->GetSession()).PSendSysMessage(LANG_BATTLEPAY_BALANCE, double(player->GetDonatePoints()) / BATTLE_PAY_CURRENCY_PRECISION);
    }
    else
    {
        PreparedStatement* stmt = LoginDatabase.GetPreparedStatement(LOGIN_UPD_BATTLEPAY_DECREMENT_DONATE_POINTS);
        stmt->setUInt32(0, uint32(points));
        stmt->setUInt32(1, session->GetAccountId());
        LoginDatabase.Execute(stmt);
    }
}

bool BattlePayMgr::HasPointsBalance(WorldSession* session, uint64 points)
{
    if (Player* player = session->GetPlayer())
    {
        uint64 balance = player->GetDonatePoints();

        if (balance >= points)
            return true;

        ChatHandler(player->GetSession()).PSendSysMessage(LANG_BATTLEPAY_NOT_ENOUGH_POINTS);
        return false;
    }
    else
    {
        PreparedStatement* stmt = LoginDatabase.GetPreparedStatement(LOGIN_SEL_BATTLEPAY_DONATE_POINTS);
        stmt->setUInt32(0, session->GetAccountId());
        PreparedQueryResult result_don = LoginDatabase.Query(stmt);

        if (!result_don)
            return false;

        Field* fields = result_don->Fetch();
        uint64 balance = fields[0].GetUInt32();

        return balance >= points;
    }
}

void BattlePayMgr::Update(uint32 diff)
{
    if (m_sendPacket)
    {
        if (m_timer <= diff)
        {
            m_sendPacket = false;
            if (GetPurchaseInfo()->GetSession())
                SendBattlePayPurchaseUpdate(GetPurchaseInfo());
        }
        else
            m_timer -= diff;
    }
}

void BattlePayMgr::SendBattlePayDistributionList(WorldSession* session)
{
    WorldPacket data(SMSG_BATTLE_PAY_GET_DISTRIBUTION_LIST_RESPONSE, 4 + 4);
    data << uint32(0);
    data.WriteBits(0, 19);
    data.FlushBits();
    session->SendPacket(&data);
}

void BattlePayMgr::SendBattlePayPurchaseList(WorldSession* session)
{
    WorldPacket data(SMSG_BATTLE_PAY_GET_PURCHASE_LIST_RESPONSE, 4 + 4);
    data.WriteBits(0, 19);
    data.FlushBits();
    data << uint32(0);
    session->SendPacket(&data);
}

void BattlePayMgr::SendBattlePayProductList(WorldSession* session)
{
    bool hasItemInfo = false, unkBit1 = false, unkBit2 = false, unkBit3 = false, unkBit4 = false, hasBattlePetResult = false, unkBit5 = false, unkBit6 = false, unkBit7 = false;

    WorldPacket data(SMSG_BATTLE_PAY_GET_PRODUCT_LIST_RESPONSE);
    data.WriteBits(m_shopEntryStore.size(), 19);
    data.WriteBits(m_productStore.size(), 19);

    for (auto&& product : m_productStore)
    {
        BattlePayProductItemsVector const* items = GetItemsByProductId(product->Id);

        std::string productTitle = product->Title;
        std::string productDescription = product->Description;
        int loc_idx = session->GetSessionDbLocaleIndex();

        if (loc_idx >= 0)
            if (BattlePayProductLocale const* locProd = GetProductLocale(product->Id))
            {
                ObjectMgr::GetLocaleString(locProd->Title, loc_idx, productTitle);
                ObjectMgr::GetLocaleString(locProd->Description, loc_idx, productDescription);
            }

        data.WriteBits(product->ChoiceType, 2);
        data.WriteBits(items ? items->size() : 0, 20);

        if (items)
        {
            for (auto&& item : *items)
            {
                bool hasProduct = false;

                data.WriteBit(false);
                data.WriteBit(hasProduct);
                data.WriteBit(hasItemInfo);

                if (hasItemInfo)
                {
                    data.WriteBits(0, 10);
                    data.WriteBits(0, 13);
                    data.WriteBit(unkBit1);
                    data.WriteBit(unkBit2);
                    data.WriteBit(unkBit3);
                    data.WriteBit(unkBit4);
                    data.WriteBits(0, 10);
                }
                data.WriteBit(hasBattlePetResult);

                if (hasBattlePetResult)
                    data.WriteBits(0, 4);
            }
        }
        data.WriteBit(!productTitle.empty() ? true : false);

        if (!productTitle.empty())
        {
            data.WriteBit(product->DisplayId ? true : false);
            data.WriteBits(productTitle.size(), 10);
            data.WriteBits(productDescription.size(), 13);
            data.WriteBits(0, 10);
            data.WriteBit(product->FlagsInfo ? true : false);
            data.WriteBit(unkBit5);
            data.WriteBit(product->Icon ? true : false);
        }
    }

    data.WriteBits(m_groupStore.size(), 20);

    for (auto&& entry : m_shopEntryStore)
    {
        std::string entryTitle = entry->Title;
        std::string entryDescription = entry->Description;
        int loc_idx = session->GetSessionDbLocaleIndex();

        if (loc_idx >= 0)
            if (BattlePayShopEntryLocale const* locEntry = GetShopEntryLocale(entry->Id))
            {
                ObjectMgr::GetLocaleString(locEntry->Title, loc_idx, entryTitle);
                ObjectMgr::GetLocaleString(locEntry->Description, loc_idx, entryDescription);
            }

        data.WriteBit(!entryTitle.empty() ? true : false);

        if (!entryTitle.empty())
        {
            data.WriteBits(entryTitle.size(), 10);
            data.WriteBit(unkBit6);
            data.WriteBits(0, 10);
            data.WriteBits(entryDescription.size(), 13);
            data.WriteBit(entry->DisplayId);
            data.WriteBit(entry->Icon);
            data.WriteBit(unkBit7);
        }
    }

    for (auto&& group : m_groupStore)
    {
        std::string groupName = group->Name;
        int loc_idx = session->GetSessionDbLocaleIndex();

        if (loc_idx >= 0)
            if (BattlePayGroupLocale const* locGroup = GetGroupLocale(group->Id))
                ObjectMgr::GetLocaleString(locGroup->Name, loc_idx, groupName);

        data.WriteBits(groupName.size(), 8);
    }

    data.FlushBits();

    for (auto&& group : m_groupStore)
    {
        std::string groupName = group->Name;
        int loc_idx = session->GetSessionDbLocaleIndex();

        if (loc_idx >= 0)
            if (BattlePayGroupLocale const* locGroup = GetGroupLocale(group->Id))
                ObjectMgr::GetLocaleString(locGroup->Name, loc_idx, groupName);

        data << uint32(group->Index);
        data.WriteString(groupName);
        data << uint8(group->Type);
        data << uint32(group->Icon);
        data << uint32(group->Id);
    }

    for (auto&& product : m_productStore)
    {
        BattlePayProductItemsVector const* items = GetItemsByProductId(product->Id);

        std::string productTitle = product->Title;
        std::string productDescription = product->Description;
        int loc_idx = session->GetSessionDbLocaleIndex();

        if (loc_idx >= 0)
            if (BattlePayProductLocale const* locProd = GetProductLocale(product->Id))
            {
                ObjectMgr::GetLocaleString(locProd->Title, loc_idx, productTitle);
                ObjectMgr::GetLocaleString(locProd->Description, loc_idx, productDescription);
            }

        data << uint8(product->Type);

        if (items)
        {
            for (auto&& item : *items)
            {
                if (hasItemInfo)
                {
                    if (unkBit2)
                        data << uint32(0);

                    if (unkBit3)
                        data << uint32(0);

                    if (unkBit4)
                        data << uint32(0);

                    data.WriteString("");

                    if (unkBit1)
                        data << uint32(0);

                    data.WriteString("");
                    data.WriteString("");
                }

                data << uint32(item.ItemId);
                data << uint32(item.Count);
                data << uint32(item.Id);
            }
        }

        if (!productTitle.empty())
        {
            if (product->DisplayId)
                data << uint32(product->DisplayId);

            if (product->Icon)
                data << uint32(product->Icon);

            data.WriteString("");
            data.WriteString(productTitle);

            if (unkBit5)
                data << uint32(0);

            if (product->FlagsInfo)
                data << uint32(product->FlagsInfo);

            data.WriteString(productDescription);
        }

        data << uint32(product->Id);
        data << uint32(product->Flags);

        uint64 price = product->Price * BATTLE_PAY_CURRENCY_PRECISION;
        float discount = float(product->Discount) / 100;
        uint64 currentPrice = price - (price * discount);

        data << uint64(price);
        data << uint64(currentPrice);
    }

    for (auto&& entry : m_shopEntryStore)
    {
        std::string entryTitle = entry->Title;
        std::string entryDescription = entry->Description;
        int loc_idx = session->GetSessionDbLocaleIndex();

        if (loc_idx >= 0)
            if (BattlePayShopEntryLocale const* locEntry = GetShopEntryLocale(entry->Id))
            {
                ObjectMgr::GetLocaleString(locEntry->Title, loc_idx, entryTitle);
                ObjectMgr::GetLocaleString(locEntry->Description, loc_idx, entryDescription);
            }

        if (!entryTitle.empty())
        {
            if (unkBit6)
                data << uint32(0);

            data.WriteString("");

            if (unkBit7)
                data << uint32(unkBit7);

            if (entry->Icon)
                data << uint32(entry->Icon);

            if (entry->DisplayId)
                data << uint32(entry->DisplayId);

            data.WriteString(entryDescription);
            data.WriteString(entryTitle);
        }

        data << uint32(entry->Flags);
        data << uint8(entry->Banner);
        data << uint32(entry->Id);
        data << int32(entry->Index);
        data << uint32(entry->GroupId);
        data << uint32(entry->ProductId);
    }

    data << uint32(GetStoreCurrency());
    data << uint32(BATTLE_PAY_STATUS_OK);

    session->SendPacket(&data);
}

void BattlePayMgr::SendBattlePayDistributionUpdate(WorldSession* session, uint32 productId, uint8 status)
{
    BattlePayProduct* product = GetProductId(productId);
    if (!product)
        return;

    ObjectGuid guid(0);
    if (Player* player = session->GetPlayer())
        guid = player->GetGUID();
    ObjectGuid guid2 = 0;

    bool HasBattlePayProduct = product != nullptr;

    std::string title = product->Title;
    std::string description = product->Description;
    int loc_idx = session->GetSessionDbLocaleIndex();

    if (loc_idx >= 0)
        if (BattlePayShopEntryLocale const* locEntry = GetShopEntryLocale(product->Id))
        {
            ObjectMgr::GetLocaleString(locEntry->Title, loc_idx, title);
            ObjectMgr::GetLocaleString(locEntry->Description, loc_idx, description);
        }

    WorldPacket data(SMSG_BATTLE_PAY_DISTRIBUTION_UPDATE);
    data.WriteGuidMask(guid, 5, 0);
    data.WriteBit(HasBattlePayProduct);
    data.WriteGuidMask(guid, 1);
    data.WriteGuidMask(guid2, 4, 7, 0);
    data.WriteBit(0); // Revoked
    data.WriteGuidMask(guid2, 1, 2);

    if (HasBattlePayProduct)
    {
        data.WriteBits(1, 2);
        data.WriteBits(0, 20);
        data.WriteBit(!title.empty());

        if (!title.empty())
        {
            data.WriteBits(0, 10);
            data.WriteBit(0);
            data.WriteBits(title.length(), 10);
            data.WriteBit(0);
            data.WriteBit(0);
            data.WriteBits(description.length(), 13);
            data.WriteBit(0); // bool11
        }
    }

    data.WriteGuidMask(guid, 7);
    data.WriteGuidMask(guid2, 6);
    data.WriteGuidMask(guid, 2);
    data.WriteGuidMask(guid2, 5);
    data.WriteGuidMask(guid, 3, 6);
    data.WriteGuidMask(guid2, 3);
    data.WriteGuidMask(guid, 4);

    data.FlushBits();

    if (HasBattlePayProduct)
    {
        data << int32(0);
        data << int64(0);
        data.WriteString(description);
        data.WriteString(title);
        data << int64(0);
        data << int8(product->Type);
        data << int32(0);
    }

    data << int32(product->Id);
    data.WriteGuidBytes(guid2, 4);
    data << int64(0);
    data.WriteGuidBytes(guid2, 1, 5);
    data.WriteGuidBytes(guid, 2, 4, 1, 0);
    data << int32(0);
    data.WriteGuidBytes(guid, 7);
    data.WriteGuidBytes(guid2, 0, 7);
    data << int32(0);
    data << int32(status);
    data.WriteGuidBytes(guid2, 6);
    data.WriteGuidBytes(guid, 5, 6, 3);
    data.WriteGuidBytes(guid2, 3, 2);

    session->SendPacket(&data);
}

void BattlePayMgr::SendBattlePayPurchaseUpdate(PurchaseInfo* purchase)
{
    if (!purchase || !purchase->GetSession())
        return;

    if (purchase->PurchaseStatus == BATTLE_PAY_PURCHASE_STATUS_READY && purchase->ResultCode == BATTLE_PAY_RESULT_OK)
    {
        WorldPacket data(SMSG_BATTLE_PAY_START_PURCHASE_RESPONSE);
        data << uint64(purchase->PurchaseId);
        data << uint32(1); // PurchaseResult
        data << uint32(purchase->ClientToken);
        purchase->GetSession()->SendPacket(&data);
    }

    std::string wallet = purchase->PurchaseStatus == BATTLE_PAY_PURCHASE_STATUS_ALLOWED_TO_BUY || purchase->PurchaseStatus == BATTLE_PAY_PURCHASE_STATUS_BUYING || purchase->PurchaseStatus == BATTLE_PAY_PURCHASE_STATUS_BUYED ? "Account" : "";

    WorldPacket data(SMSG_BATTLE_PAY_PURCHASE_UPDATE);
    data.WriteBits(1, 19); // PurchaseCount

    for (uint8 i = 0; i < 1; i++)
        data.WriteBits(wallet.size(), 8);
    data.FlushBits();

    for (uint8 i = 0; i < 1; i++)
    {
        data << uint32(purchase->ResultCode);
        data << uint64(purchase->PurchaseId);
        data << uint32(purchase->ProductId);
        data << uint32(purchase->PurchaseStatus);
        data.WriteString(wallet);
    }
    purchase->GetSession()->SendPacket(&data);

    if (purchase->PurchaseStatus == BATTLE_PAY_PURCHASE_STATUS_READY && purchase->ResultCode == BATTLE_PAY_RESULT_OK)
    {
        if (sBattlePayMgr->IsStoreEnabled())
            sBattlePayMgr->AddQueuedPurchaseResponse(new PurchaseInfo(purchase->GetSession(), purchase->SelectedPlayer, purchase->PurchaseId, purchase->ProductId, BATTLE_PAY_PURCHASE_STATUS_ALLOWED_TO_BUY, BATTLE_PAY_RESULT_OK, purchase->ClientToken, 0, false), 500, true);
        else
            sBattlePayMgr->AddQueuedPurchaseResponse(new PurchaseInfo(purchase->GetSession(), purchase->SelectedPlayer, purchase->PurchaseId, purchase->ProductId, BATTLE_PAY_PURCHASE_STATUS_READY, BATTLE_PAY_RESULT_UNAVAILABLE, purchase->ClientToken, 0, false), 500, true);
    }

    if (purchase->PurchaseStatus == BATTLE_PAY_PURCHASE_STATUS_ALLOWED_TO_BUY && purchase->ResultCode == BATTLE_PAY_RESULT_OK)
    {
        BattlePayProduct* product = GetProductId(purchase->ProductId);
        if (!product)
            return;

        bool validPurchase = true;

        uint32 serverToken = irand(1, 999999); // temp solution

        uint64 price = product->Price * BATTLE_PAY_CURRENCY_PRECISION;
        float discount = float(product->Discount) / 100;
        uint64 currentPrice = price - (price * discount);

        data.Initialize(SMSG_BATTLE_PAY_CONFIRM_PURCHASE);
        data << uint32(serverToken);
        data << uint64(currentPrice);
        data << uint64(purchase->PurchaseId);
        purchase->GetSession()->SendPacket(&data);

        GetPurchaseInfo()->ServerToken = serverToken;

        if (product->Flags == BATTLE_PAY_PRODUCT_DISABLES)
            validPurchase = false;
        else
        {
            bool confirmBalance = HasPointsBalance(purchase->GetSession(), currentPrice);
            if (!confirmBalance)
                validPurchase = false;
        }

        if (!validPurchase)
            sBattlePayMgr->AddQueuedPurchaseResponse(new PurchaseInfo(purchase->GetSession(), purchase->SelectedPlayer, purchase->PurchaseId, purchase->ProductId, BATTLE_PAY_PURCHASE_STATUS_ALLOWED_TO_BUY, BATTLE_PAY_RESULT_SHOP_ERROR, purchase->ClientToken, 0, false), 200, true);
    }

    if (purchase->PurchaseStatus == BATTLE_PAY_PURCHASE_STATUS_BUYING && !purchase->Buyed)
    {
        BattlePayProductItemsVector const* items = GetItemsByProductId(purchase->ProductId);
        if (!items || items->empty())
            return;

        data.Initialize(SMSG_BATTLE_PAY_DELIVERY_ENDED);
        data.WriteBits(1, 22); // count

        for (uint8 i = 0; i < 1; i++)
        {
            data << uint32(items->front().ItemId);
        }

        data << uint64(0); // DistributionID
        purchase->GetSession()->SendPacket(&data);

        AddQueuedPurchaseResponse(new PurchaseInfo(purchase->GetSession(), purchase->SelectedPlayer, purchase->PurchaseId, purchase->ProductId, BATTLE_PAY_PURCHASE_STATUS_BUYING, BATTLE_PAY_RESULT_OK, purchase->ClientToken, purchase->ServerToken, true), 1000, true);
    }

    if (purchase->PurchaseStatus == BATTLE_PAY_PURCHASE_STATUS_BUYING && purchase->Buyed)
    {
        BattlePayProduct* product = GetProductId(purchase->ProductId);
        if (!product)
            return;

        BattlePayProductItemsVector const* items = GetItemsByProductId(purchase->ProductId);
        if (!items || items->empty())
            return;

        uint32 itemid = items->front().ItemId;

        if (product->Type == BATTLE_PAY_PRODUCT_TYPE_SERVICE)
        {
            // Service products (character boost, premium) are handled by SkyFire's
            // existing Boost system; BattlePay service delivery is not enabled yet.
            SF_LOG_INFO("battlenet", "Battle Pay: service product %u purchased by account %u (no automatic delivery).", product->Id, purchase->GetSession()->GetAccountId());
        }
        else if (product->Type == BATTLE_PAY_PRODUCT_TYPE_ITEM)
        {
            if (!purchase->GetSession()->GetPlayer())
            {
                uint32 mailId = sObjectMgr->GenerateMailID();

                SQLTransaction trans = CharacterDatabase.BeginTransaction();

                std::string productTitle = product->Title;
                std::string productDescription = product->Description;
                int loc_idx = purchase->GetSession()->GetSessionDbLocaleIndex();

                if (loc_idx >= 0)
                    if (BattlePayProductLocale const* locProd = GetProductLocale(product->Id))
                    {
                        ObjectMgr::GetLocaleString(locProd->Title, loc_idx, productTitle);
                        ObjectMgr::GetLocaleString(locProd->Description, loc_idx, productDescription);
                    }

                uint32 receiverGuid = GUID_LOPART(uint64(purchase->SelectedPlayer));

                PreparedStatement* stmt = CharacterDatabase.GetPreparedStatement(CHAR_INS_MAIL);
                stmt->setUInt32(0, mailId);
                stmt->setUInt8(1, MAIL_NORMAL);
                stmt->setInt8(2, MAIL_STATIONERY_DEFAULT);
                stmt->setUInt16(3, 0);
                stmt->setUInt32(4, receiverGuid);
                stmt->setUInt32(5, receiverGuid);
                stmt->setString(6, productTitle);
                stmt->setString(7, productDescription);
                stmt->setBool(8, true);
                stmt->setUInt64(9, uint64(time(nullptr)) + 180 * DAY);
                stmt->setUInt64(10, uint64(time(nullptr)));
                stmt->setUInt32(11, 0);
                stmt->setUInt32(12, 0);
                stmt->setUInt8(13, 0);
                trans->Append(stmt);

                if (Item* item = Item::CreateItem(itemid, 1, nullptr))
                {
                    item->SaveToDB(trans);

                    PreparedStatement* itemStmt = CharacterDatabase.GetPreparedStatement(CHAR_INS_MAIL_ITEM);
                    itemStmt->setUInt32(0, mailId);
                    itemStmt->setUInt32(1, item->GetGUIDLow());
                    itemStmt->setUInt32(2, receiverGuid);
                    trans->Append(itemStmt);
                }

                CharacterDatabase.CommitTransaction(trans);
            }
            else
            {
                purchase->GetSession()->GetPlayer()->AddItem(itemid, 1);
                purchase->GetSession()->GetPlayer()->SaveToDB();
            }
        }

        uint64 price = product->Price * BATTLE_PAY_CURRENCY_PRECISION;
        float discount = float(product->Discount) / 100;
        uint64 currentPrice = price - (price * discount);

        UpdatePointsBalance(purchase->GetSession(), currentPrice);

        LoginDatabase.PExecute("INSERT INTO battlepay_log (accountId, characterGuid, realm, item, price) VALUES (%u, %u, %u, %u, %u)",
            purchase->GetSession()->GetAccountId(), GUID_LOPART(uint64(purchase->SelectedPlayer)), realmID, itemid, uint32(currentPrice / BATTLE_PAY_CURRENCY_PRECISION));

        SendBattlePayPurchaseUpdate(new PurchaseInfo(purchase->GetSession(), purchase->SelectedPlayer, purchase->PurchaseId, purchase->ProductId, BATTLE_PAY_PURCHASE_STATUS_BUYED, BATTLE_PAY_RESULT_OK, purchase->ClientToken, purchase->ServerToken, true));
    }
}
