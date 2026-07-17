/// @desc defence_save( defence, name )
/// @arg defence
/// @arg name

defence = argument0;
namE = argument1;
nAme = "";
size = defence_size(defence);

if ( size > 0 ){
    if ( namE != "" ){
        nAme = namE;
    }
    
    ini_open( working_directory + 'mydefence' + string(EXTERNAL_DEFENCES) + '.sav' );
    
        ini_write_real( "SIZE", "size", size );
        ini_write_string( "NAME", "name", nAme );
    
        for ( i=0; i<size; i++ ){
        
            get = defence_get_value( defence, i );
            level = get.upgrade_level;
            
            with ( get ){
                name = object_get_name( object_index );
                ini_write_string( "defence" + string(other.i), "name", name );
                ini_write_real( "defence" + string(other.i), "level", other.level );
            }
            
        }
        
    ini_close();
    
    EXTERNAL_DEFENCES += 1;
    save_gamebase64();
}
