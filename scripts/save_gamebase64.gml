/// @desc save_gamebase64()

if ( file_exists( 'game_sav.sav' ) ){
    file_delete( 'game_sav.sav' );
}

ini_open( 'game_sav.sav' );

    def = base64_encode(string(EXTERNAL_DEFENCES));
    rup = base64_encode(string(RUPEES));
    
    total_def = base64_encode("dtotal");
    total_rup = base64_encode("rupees");
    
    ini_write_string( "Defences", total_def, def );
    ini_write_string( "Account", total_rup, rup );
    
    ini_write_string( "Settings", "Resolution", GLOBAL_RESOLUTION );
    ini_write_real( "Settings", "RoomSpeed", ROOM_SPD );
    ini_write_real( "Settings", "FullScreen", FULLSCREEN );
    ini_write_real( "Stages", "Unlocked", STAGES_UNLOCKED );
    ini_read_real( "Settings", "Defence_Create", _DEFENCE_CREATE );
    ini_read_real( "Settings", "Bonus_Create", _BONUS_CREATE );
    
ini_close();
