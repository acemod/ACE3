// Other addons can add their own ringtones here
class ACE_Phone_Ringtones {
    class ACE_Classic {
        displayName = CSTRING(Ringtone_Classic);
        sound = QPATHTO_R(data\sounds\ring_classic.wss); // ACE Explosives' ringtone with a pause
        duration = 2.2;
        volume = 0.4;
    };
    class ACE_Beep {
        displayName = CSTRING(Ringtone_Beep);
        sound = QPATHTO_R(data\sounds\ring_beep.wss);
        duration = 1.55;
    };
    // Johann Sebastian Bach, BWV 1067
    class ACE_Badinerie {
        displayName = CSTRING(Ringtone_Badinerie);
        sound = QPATHTO_R(data\sounds\ring_badinerie.wss);
        duration = 3.7;
    };
    // Ludwig van Beethoven, WoO 59
    class ACE_Elise {
        displayName = CSTRING(Ringtone_Elise);
        sound = QPATHTO_R(data\sounds\ring_elise.wss);
        duration = 3.45;
    };
    // Wolfgang Amadeus Mozart, KV 550
    class ACE_Symphony {
        displayName = CSTRING(Ringtone_Symphony);
        sound = QPATHTO_R(data\sounds\ring_symphony.wss);
        duration = 4.05;
    };
    // Johann Sebastian Bach, BWV 565
    class ACE_Toccata {
        displayName = CSTRING(Ringtone_Toccata);
        sound = QPATHTO_R(data\sounds\ring_toccata.wss);
        duration = 2.65;
    };
    class ACE_Oriental {
        displayName = CSTRING(Ringtone_Oriental);
        sound = QPATHTO_R(data\sounds\ring_oriental.wss);
        duration = 3.5;
    };
};
