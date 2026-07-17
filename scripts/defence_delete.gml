/// @desc defence_delete( defence, name );

defence_ = argument0;
naMe = argument1;
pos = defence_file_return( naMe );

for ( i=pos; i < EXTERNAL_DEFENCES; i++ ){

    // DELETE THE DEFENCE ON THE POSITION
    if ( file_exists( working_directory + 'mydefence' + string(i) + '.sav'  ) ){
        file_delete( working_directory + 'mydefence' + string(i) + '.sav' );
    }
    
    // LOAD THE SIZE AND NAME OF THE DEFENCE NEXT TO THE DELETED ONE IF EXISTS
    if ( file_exists( working_directory + 'mydefence' + string(i+1) + '.sav' ) ){
        S = 0;
        N = "";
        ini_open( working_directory + 'mydefence' + string(i+1) + '.sav' );
            S = ini_read_real( "SIZE", "size", 0 );
            N = ini_read_string( "NAME", "name", string( irandom(999999) ) );
        ini_close();
        // LOAD THE NEXT DEFENCE INFO
        for ( j=0; j<S; j++ ){
        
            N2 = "";
            L = 0;
            ini_open( working_directory + 'mydefence' + string(i+1) + '.sav' );
                N2 = ini_read_string( "defence" + string(j), "name", "default" );
                L = ini_read_real( "defence" + string(j), "level", 0 );
            ini_close();
            
            // WRITE INFO IN THE PREVIOUS DEFENCE
            ini_open( working_directory + 'mydefence' + string(i) + '.sav' );
                ini_write_string( "defence" + string(j), "name", N2 );
                ini_write_real( "defence" + string(j), "level", L );
            ini_close();
        }
        // WRITE THE SIZE AND NAME OF THE DEFENCE IN THE PLACE OF THE DELETED ONE
        if ( file_exists( working_directory + 'mydefence' + string(i) + '.sav' ) ){
            ini_open( working_directory + 'mydefence' + string(i) + '.sav' );
                ini_write_real( "SIZE", "size", S );
                ini_write_string( "NAME", "name", N );
            ini_close();
        }
    }
}

EXTERNAL_DEFENCES -= 1;

save_gamebase64();
