/// @desc load_gamebase64()

ini_open( 'game_sav.sav' );
    
    total_def = base64_encode("dtotal");   
    total_rup = base64_encode("rupees");
    
    def = ini_read_string( "Defences", total_def, "MA==" );
    rup = ini_read_string( "Account", total_rup, "MA==" );
    
    EXTERNAL_DEFENCES = real( base64_decode(def) );
    RUPEES = real( base64_decode(rup) );
    
    GLOBAL_RESOLUTION = ini_read_string( "Settings", "Resolution", "1024x768" );
    ROOM_SPD = ini_read_real( "Settings", "RoomSpeed", 30 );
    FULLSCREEN = ini_read_real( "Settings", "FullScreen", true );
    STAGES_UNLOCKED = ini_read_real( "Stages", "Unlocked", 1 );
    _DEFENCE_CREATE = ini_read_real( "Settings", "Defence_Create", false );
    _BONUS_CREATE = ini_read_real( "Settings", "bonus_Create", false );
              
ini_close();
