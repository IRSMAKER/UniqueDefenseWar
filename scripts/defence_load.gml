/// @desc defence_load()

if ( EXTERNAL_DEFENCES > 0 ){

    full_list = ds_list_create();
    
    size = 0;
    _name = "";
    
    for ( i=0; i < EXTERNAL_DEFENCES; i++ ){
    
        ini_open( working_directory + 'mydefence' + string(i) + '.sav' );
            size = ini_read_real( "SIZE", "size", 0 );
            _name = ini_read_string( "NAME", "name", string( irandom(999999) ) );
        ini_close();
    
        temp_list[i] = ds_list_create();
        
        for ( j=0; j<size; j++ ){
            
            ini_open( working_directory + 'mydefence' + string(i) + '.sav' );
    
                name = ini_read_string( "defence" + string(j), "name", "default" );
                level = ini_read_real( "defence" + string(j), "level", 0 );
            
                ds_list_add( temp_list[i], name );
                ds_list_add( temp_list[i], level );
            
            ini_close();
        }
        ds_list_add( full_list, temp_list[i] );
        ds_list_add( full_list, _name );
    }

    return full_list;
    
    ds_list_destroy( full_list );
    ds_list_destroy( temp_list );
} else {
    return 0;
}
