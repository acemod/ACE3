// The voice links of ACRE2 are global, so the server handles them for both players
class ACE_Phone_VoiceSystems {
    class ACE_ACRE2 {
        priority = 20;
        condition = "true";
        getRoom = QUOTE(call FUNC(getRoomACRE2));
        onServerStart = QUOTE(call FUNC(startLinkACRE2));
        onServerUpdate = QUOTE(call FUNC(updateLinkACRE2));
        onServerStop = QUOTE(call FUNC(stopLinkACRE2));
    };
};
