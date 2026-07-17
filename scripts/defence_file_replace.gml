/// @desc defence_file_replace( defence, name )

defence_ = argument0;
naMe = argument1;
I = defence_file_return( naMe );

if ( EXTERNAL_DEFENCES > 0 ){

    if ( file_exists( working_directory + 'mydefence' + string(I) + '.sav' ) ){
        file_delete( working_directory + 'mydefence' + string(I) + '.sav' );
    }

    size = defence_size(defence_);
    
    ini_open( working_directory + 'mydefence' + string(I) + '.sav' );
    
        ini_write_real( "SIZE", "size", size );
        ini_write_string( "NAME", "name", naMe );
    
        for ( i=0; i<size; i++ ){
        
            get = defence_get_value( defence_, i );
            level = get.upgrade_level;
            
            name = object_get_name( get.object_index );
            ini_write_string( "defence" + string(i), "name", name );
            ini_write_real( "defence" + string(i), "level", level );
        }
        
    ini_close();
    
    save_gamebase64();
    
}
