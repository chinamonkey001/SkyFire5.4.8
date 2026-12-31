/*
* Ported from Pandaria 5.4.8 custom_reward.cpp to SkyFire_548.
* Played-time reward script (item reward or Battle Pay balance).
*/

#include "Chat.h"
#include "DatabaseEnv.h"
#include "Player.h"
#include "ScriptMgr.h"
#include "World.h"
#include <unordered_map>

// Matches BATTLE_PAY_CURRENCY_PRECISION in BattlePayMgr.h (10000 units = 1.00 point)
static constexpr uint32 BATTLE_PAY_CURRENCY_PRECISION = 10000;

enum PlayedTimeRewardStrings : int32
{
    LANG_PLAYED_TIME_REWARD_GRANTED = 15033
};

class played_time_reward : public PlayerScript
{
public:
    played_time_reward() : PlayerScript("played_time_reward") { }

    void OnUpdate(Player* player, uint32 diff) override
    {
        if (!player)
            return;

        uint64 guid = player->GetGUID();
        uint32& elapsed = _playedTimes[guid];
        elapsed += diff;

        uint32 interval = sWorld->getIntConfig(WorldIntConfigs::CONFIG_TIME_REWARD_INTERVAL) * 1000;
        if (!interval)
            return;

        if (elapsed < interval)
            return;

        elapsed -= interval;

        if (!player->IsInWorld() || !sWorld->GetBoolConfig(WorldBoolConfigs::CONFIG_TIME_REWARD_ENABLED))
            return;

        ChatHandler(player->GetSession()).PSendSysMessage(LANG_PLAYED_TIME_REWARD_GRANTED);

        if (sWorld->GetBoolConfig(WorldBoolConfigs::CONFIG_TIME_REWARD_ITEM_ENABLED))
        {
            uint32 itemId = sWorld->getIntConfig(WorldIntConfigs::CONFIG_TIME_REWARD_ITEM_ID);
            uint32 itemCount = sWorld->getIntConfig(WorldIntConfigs::CONFIG_TIME_REWARD_ITEM_COUNT);
            player->AddItem(itemId, itemCount);
        }
        else
        {
            PreparedStatement* stmt = LoginDatabase.GetPreparedStatement(LOGIN_UPD_BATTLEPAY_INCREMENT_DONATE_POINTS);
            // account.dp uses Battle Pay precision (10000 units = 1.00 point)
            uint32 points = sWorld->getIntConfig(WorldIntConfigs::CONFIG_TIME_REWARD_VP_COUNT) * uint32(BATTLE_PAY_CURRENCY_PRECISION);
            stmt->setUInt32(0, points);
            stmt->setUInt32(1, player->GetSession()->GetAccountId());
            LoginDatabase.Execute(stmt);
        }
    }

    void OnLogout(Player* player) override
    {
        if (player)
            _playedTimes.erase(player->GetGUID());
    }

private:
    std::unordered_map<uint64, uint32> _playedTimes;
};

void AddSC_custom_reward()
{
    new played_time_reward();
}
