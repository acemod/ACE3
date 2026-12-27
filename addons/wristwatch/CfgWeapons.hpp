class CfgWeapons {
    class ItemWatch;
    class ACE_Wristwatch: ItemWatch {
        ACE_hideItemType = "Watch";

        author = ECSTRING(common,ACETeam);
        displayName = CSTRING(DisplayName);
        descriptionShort = CSTRING(Description);
        model = QPATHTOF(data\wristwatch.p3d);
        picture = QPATHTOF(ui\icon_ca.paa);
    };
};
