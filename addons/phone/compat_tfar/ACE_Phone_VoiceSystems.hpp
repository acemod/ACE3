// TFAR has no voice links, so both players join the same intercom. Everybody only changes that on their own machine
class ACE_Phone_VoiceSystems {
    class ACE_TFAR {
        priority = 20;
        condition = "missionNamespace getVariable ['TFAR_enableIntercom', true]";
        getRoom = QUOTE(call FUNC(getRoomTFAR));
        onStart = QUOTE(call FUNC(startLinkTFAR));
        onStop = QUOTE(call FUNC(stopLinkTFAR));
    };
};
