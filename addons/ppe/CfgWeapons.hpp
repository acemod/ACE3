#define CBRN_SUIT \
    GVAR(head) = 3; \
    GVAR(body) = 3

class CfgWeapons {
    // Suits, the hood is part of the uniform
    class Uniform_Base;
    class U_B_CBRN_Suit_01_MTP_F: Uniform_Base {
        CBRN_SUIT;
    };
    class U_B_CBRN_Suit_01_Tropic_F: Uniform_Base {
        CBRN_SUIT;
    };
    class U_B_CBRN_Suit_01_Wdl_F: Uniform_Base {
        CBRN_SUIT;
    };
    class U_C_CBRN_Suit_01_Blue_F: Uniform_Base {
        CBRN_SUIT;
    };
    class U_C_CBRN_Suit_01_White_F: Uniform_Base {
        CBRN_SUIT;
    };
    class U_I_CBRN_Suit_01_AAF_F: Uniform_Base {
        CBRN_SUIT;
    };
    class U_I_E_CBRN_Suit_01_EAF_F: Uniform_Base {
        CBRN_SUIT;
    };

    // Helmets, closed visors of other pilot and crew helmets are covered by ACE_Protection (see ace_goggles)
    class H_HelmetB;
    class H_HelmetO_ViperSP_hex_F: H_HelmetB {
        GVAR(eyes) = 2;
        GVAR(head) = 2;
    };
    class H_PilotHelmetFighter_B: H_HelmetB {
        GVAR(eyes) = 2;
        GVAR(airways) = 2;
        GVAR(head) = 2;
    };
};
