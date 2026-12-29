/*
* This file is part of Project SkyFire https://www.projectskyfire.org.
* See LICENSE.md file for Copyright information
*
* Battle Pay (in-game shop) handlers.
* Ported from pandaria_5.4.8 (TrinityCore 5.4.8 fork) and adapted to SkyFire 5.4.8.
*/

#include "BattlePayMgr.h"
#include "WorldPacket.h"
#include "WorldSession.h"
#include "Player.h"
#include "Log.h"

void WorldSession::HandleBattlePayGetProductList(WorldPacket& /*recvData*/)
{
    SF_LOG_DEBUG("network", "WORLD: Received CMSG_BATTLE_PAY_GET_PRODUCT_LIST");

    if (!sBattlePayMgr->IsStoreEnabled())
    {
        WorldPacket data(SMSG_BATTLE_PAY_GET_PRODUCT_LIST_RESPONSE);

        data.WriteBits(0, 19);
        data.WriteBits(0, 19);
        data.WriteBits(0, 20);
        data.FlushBits();

        data << uint32(BATTLE_PAY_CURRENCY_UNKNOWN);
        data << uint32(BATTLE_PAY_STATUS_UNAVAILABLE);
        SendPacket(&data);
        return;
    }

    sBattlePayMgr->SendBattlePayProductList(this);
    sBattlePayMgr->SendPointsBalance(this);
}

void WorldSession::HandleBattlePayStartPurchase(WorldPacket& recvData)
{
    SF_LOG_DEBUG("network", "WORLD: Received CMSG_BATTLE_PAY_START_PURCHASE");

    uint32 productID = recvData.read<uint32>();
    uint32 clientToken = recvData.read<uint32>();

    ObjectGuid guid;
    recvData.ReadGuidMask(guid, 2, 3, 5, 1, 4, 7, 0, 6);
    recvData.ReadGuidBytes(guid, 5, 3, 7, 1, 4, 0, 6, 2);

    uint32 purchaseId = irand(1, 999999); // temp solution

    sBattlePayMgr->AddQueuedPurchaseResponse(new PurchaseInfo(this, guid, purchaseId, productID, BATTLE_PAY_PURCHASE_STATUS_READY, BATTLE_PAY_RESULT_OK, clientToken, 0, false), 500, true);
}

void WorldSession::HandleBattlePayGetPurchaseList(WorldPacket& /*recvData*/)
{
    SF_LOG_DEBUG("network", "WORLD: Received CMSG_BATTLE_PAY_GET_PURCHASE_LIST");

    sBattlePayMgr->SendBattlePayPurchaseList(this);
}

void WorldSession::HandleBattlePayConfirmPurchaseResponse(WorldPacket& recvData)
{
    SF_LOG_DEBUG("network", "WORLD: Received CMSG_BATTLE_PAY_CONFIRM_PURCHASE_RESPONSE");

    uint64 currentPrice = recvData.read<uint64>(); // TODO: use it!
    uint32 serverToken = recvData.read<uint32>();
    bool confirm = recvData.read<bool>();

    PurchaseInfo* purchase = sBattlePayMgr->GetPurchaseInfo();
    if (!purchase)
        return;

    if (confirm && serverToken == purchase->ServerToken)
        sBattlePayMgr->AddQueuedPurchaseResponse(new PurchaseInfo(this, purchase->SelectedPlayer, purchase->PurchaseId, purchase->ProductId, BATTLE_PAY_PURCHASE_STATUS_BUYING, BATTLE_PAY_RESULT_OK, purchase->ClientToken, serverToken, false), 8000, true); // do not touch timers! everything here should be as it is! decreasing timer will cause errors, for example: window with purchase close automatically and causing random client crashes
    else
        sBattlePayMgr->SendBattlePayPurchaseUpdate(new PurchaseInfo(this, purchase->SelectedPlayer, purchase->PurchaseId, purchase->ProductId, BATTLE_PAY_PURCHASE_STATUS_ALLOWED_TO_BUY, BATTLE_PAY_RESULT_DECLINED, purchase->ClientToken, 0, false));
}
