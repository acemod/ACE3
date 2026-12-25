// Items without an entry for the eyes fall back to ACE_Protection (see ace_goggles), so goggles don't need to be listed here
class CfgGlasses {
    class None;

    // Full face masks
    // Values assume a working air supply, missing filters or hoses have to be handled with ace_ppe_fnc_setLimit
    class G_AirPurifyingRespirator_01_base_F: None {
        GVAR(eyes) = 3;
        GVAR(airways) = 3;
    };
    class G_RegulatorMask_base_F: None {
        GVAR(eyes) = 3;
        GVAR(airways) = 3;
    };

    // Dust masks
    class G_Respirator_base_F: None {
        GVAR(airways) = 2;
    };

    // Cloth
    class G_Balaclava_blk: None {
        GVAR(airways) = 1;
        GVAR(head) = 1;
    };
    class G_Balaclava_TI_blk_F: None {
        GVAR(airways) = 1;
        GVAR(head) = 1;
    };
    class G_Bandanna_blk: G_Balaclava_blk {
        GVAR(head) = 0;
    };
};
