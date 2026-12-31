/*
* AuctionHouseBot command script (ported/adapted for SkyFire_548 / RBAC command interface).
*/

#include "ScriptMgr.h"
#include "AuctionHouseBot.h"
#include "Chat.h"
#include "RBAC.h"

enum AHBotCommandStrings : int32
{
    LANG_AHBOT_ITEM_AMOUNT        = 16016,
    LANG_AHBOT_ITEM_RATIO         = 16017,
    LANG_AHBOT_CONFIG_RELOADED    = 16018,
    LANG_AHBOT_STATUS_TOTAL       = 16019,
    LANG_AHBOT_STATUS_QUALITY     = 16020
};

class ahbot_commandscript : public CommandScript
{
public:
    ahbot_commandscript() : CommandScript("ahbot_commandscript") { }

    std::vector<ChatCommand> GetCommands() const override
    {
        static std::vector<ChatCommand> ahbotItemsAmountCommandTable =
        {
            { "gray",   rbac::RBAC_PERM_COMMAND_DEBUG, true, &HandleAHBotItemsAmountQualityCommand<AUCTION_QUALITY_GRAY>,   "" },
            { "white",  rbac::RBAC_PERM_COMMAND_DEBUG, true, &HandleAHBotItemsAmountQualityCommand<AUCTION_QUALITY_WHITE>,  "" },
            { "green",  rbac::RBAC_PERM_COMMAND_DEBUG, true, &HandleAHBotItemsAmountQualityCommand<AUCTION_QUALITY_GREEN>,  "" },
            { "blue",   rbac::RBAC_PERM_COMMAND_DEBUG, true, &HandleAHBotItemsAmountQualityCommand<AUCTION_QUALITY_BLUE>,   "" },
            { "purple", rbac::RBAC_PERM_COMMAND_DEBUG, true, &HandleAHBotItemsAmountQualityCommand<AUCTION_QUALITY_PURPLE>, "" },
            { "orange", rbac::RBAC_PERM_COMMAND_DEBUG, true, &HandleAHBotItemsAmountQualityCommand<AUCTION_QUALITY_ORANGE>, "" },
            { "yellow", rbac::RBAC_PERM_COMMAND_DEBUG, true, &HandleAHBotItemsAmountQualityCommand<AUCTION_QUALITY_YELLOW>, "" },
            { "",       rbac::RBAC_PERM_COMMAND_DEBUG, true, &HandleAHBotItemsAmountCommand, "" },
        };

        static std::vector<ChatCommand> ahbotItemsRatioCommandTable =
        {
            { "alliance", rbac::RBAC_PERM_COMMAND_DEBUG, true, &HandleAHBotItemsRatioHouseCommand<AUCTION_HOUSE_ALLIANCE>, "" },
            { "horde",    rbac::RBAC_PERM_COMMAND_DEBUG, true, &HandleAHBotItemsRatioHouseCommand<AUCTION_HOUSE_HORDE>,    "" },
            { "neutral",  rbac::RBAC_PERM_COMMAND_DEBUG, true, &HandleAHBotItemsRatioHouseCommand<AUCTION_HOUSE_NEUTRAL>,  "" },
            { "",         rbac::RBAC_PERM_COMMAND_DEBUG, true, &HandleAHBotItemsRatioCommand, "" },
        };

        static std::vector<ChatCommand> ahbotCommandTable =
        {
            { "items",   rbac::RBAC_PERM_COMMAND_DEBUG, true, nullptr, "", ahbotItemsAmountCommandTable },
            { "ratio",   rbac::RBAC_PERM_COMMAND_DEBUG, true, nullptr, "", ahbotItemsRatioCommandTable },
            { "rebuild", rbac::RBAC_PERM_COMMAND_DEBUG, true, &HandleAHBotRebuildCommand, "" },
            { "reload",  rbac::RBAC_PERM_COMMAND_DEBUG, true, &HandleAHBotReloadCommand, "" },
            { "status",  rbac::RBAC_PERM_COMMAND_DEBUG, true, &HandleAHBotStatusCommand, "" },
        };

        static std::vector<ChatCommand> commandTable =
        {
            { "ahbot", rbac::RBAC_PERM_COMMAND_DEBUG, true, nullptr, "", ahbotCommandTable },
        };

        return commandTable;
    }

    static char const* GetQualityName(AuctionQuality quality)
    {
        switch (quality)
        {
            case AUCTION_QUALITY_GRAY:   return "gray";
            case AUCTION_QUALITY_WHITE:  return "white";
            case AUCTION_QUALITY_GREEN:  return "green";
            case AUCTION_QUALITY_BLUE:   return "blue";
            case AUCTION_QUALITY_PURPLE: return "purple";
            case AUCTION_QUALITY_ORANGE: return "orange";
            default:                     return "yellow";
        }
    }

    static bool HandleAHBotItemsAmountCommand(ChatHandler* handler, char const* args)
    {
        uint32 qVals[MAX_AUCTION_QUALITY];
        char* arg = strtok((char*)args, " ");
        for (int i = 0; i < MAX_AUCTION_QUALITY; ++i)
        {
            if (!arg)
                return false;
            qVals[i] = atoi(arg);
            arg = strtok(nullptr, " ");
        }

        sAuctionBot->SetItemsAmount(qVals);

        for (int i = 0; i < MAX_AUCTION_QUALITY; ++i)
            handler->PSendSysMessage(LANG_AHBOT_ITEM_AMOUNT, GetQualityName(AuctionQuality(i)), sAuctionBotConfig->GetConfigItemQualityAmount(AuctionQuality(i)));

        return true;
    }

    template <AuctionQuality Q>
    static bool HandleAHBotItemsAmountQualityCommand(ChatHandler* handler, char const* args)
    {
        char* arg = strtok((char*)args, " ");
        if (!arg)
            return false;
        uint32 qualityVal = atoi(arg);

        sAuctionBot->SetItemsAmountForQuality(Q, qualityVal);
        handler->PSendSysMessage(LANG_AHBOT_ITEM_AMOUNT, GetQualityName(Q), sAuctionBotConfig->GetConfigItemQualityAmount(Q));
        return true;
    }

    static bool HandleAHBotItemsRatioCommand(ChatHandler* handler, char const* args)
    {
        uint32 rVal[MAX_AUCTION_HOUSE_TYPE];
        char* arg = strtok((char*)args, " ");
        for (int i = 0; i < MAX_AUCTION_HOUSE_TYPE; ++i)
        {
            if (!arg)
                return false;
            rVal[i] = atoi(arg);
            arg = strtok(nullptr, " ");
        }

        sAuctionBot->SetItemsRatio(rVal[0], rVal[1], rVal[2]);

        for (int i = 0; i < MAX_AUCTION_HOUSE_TYPE; ++i)
            handler->PSendSysMessage(LANG_AHBOT_ITEM_RATIO, AuctionBotConfig::GetHouseTypeName(AuctionHouseType(i)), sAuctionBotConfig->GetConfigItemAmountRatio(AuctionHouseType(i)));

        return true;
    }

    template <AuctionHouseType H>
    static bool HandleAHBotItemsRatioHouseCommand(ChatHandler* handler, char const* args)
    {
        char* arg = strtok((char*)args, " ");
        if (!arg)
            return false;
        uint32 ratioVal = atoi(arg);

        sAuctionBot->SetItemsRatioForHouse(H, ratioVal);
        handler->PSendSysMessage(LANG_AHBOT_ITEM_RATIO, AuctionBotConfig::GetHouseTypeName(H), sAuctionBotConfig->GetConfigItemAmountRatio(H));
        return true;
    }

    static bool HandleAHBotRebuildCommand(ChatHandler* /*handler*/, char const* args)
    {
        char* arg = strtok((char*)args, " ");
        bool all = (arg && strcmp(arg, "all") == 0);
        sAuctionBot->Rebuild(all);
        return true;
    }

    static bool HandleAHBotReloadCommand(ChatHandler* handler, char const* /*args*/)
    {
        sAuctionBot->ReloadAllConfig();
        handler->SendSysMessage(LANG_AHBOT_CONFIG_RELOADED);
        return true;
    }

    static bool HandleAHBotStatusCommand(ChatHandler* handler, char const* args)
    {
        bool all = (args && strstr(args, "all") != nullptr);

        AuctionHouseBotStatusInfo statusInfo;
        sAuctionBot->PrepareStatusInfos(statusInfo);

        handler->PSendSysMessage(LANG_AHBOT_STATUS_TOTAL,
            statusInfo[AUCTION_HOUSE_ALLIANCE].ItemsCount,
            statusInfo[AUCTION_HOUSE_HORDE].ItemsCount,
            statusInfo[AUCTION_HOUSE_NEUTRAL].ItemsCount,
            statusInfo[AUCTION_HOUSE_ALLIANCE].ItemsCount + statusInfo[AUCTION_HOUSE_HORDE].ItemsCount + statusInfo[AUCTION_HOUSE_NEUTRAL].ItemsCount);

        if (all)
        {
            for (int i = 0; i < MAX_AUCTION_QUALITY; ++i)
                handler->PSendSysMessage(LANG_AHBOT_STATUS_QUALITY,
                    GetQualityName(AuctionQuality(i)),
                    statusInfo[AUCTION_HOUSE_ALLIANCE].QualityInfo[i],
                    statusInfo[AUCTION_HOUSE_HORDE].QualityInfo[i],
                    statusInfo[AUCTION_HOUSE_NEUTRAL].QualityInfo[i]);
        }

        return true;
    }
};

void AddSC_ahbot_commandscript()
{
    new ahbot_commandscript();
}
