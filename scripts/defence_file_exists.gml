/// @desc defence_file_exists( defence, name )

def = argument0;
name = argument1;

if ( EXTERNAL_DEFENCES > 0 ){

    Name = "";
    
    for ( i=0; i < EXTERNAL_DEFENCES; i++ ){
    
        ini_open( working_directory + 'mydefence' + string(i) + '.sav' );
            Name = ini_read_string( "NAME", "name", string( irandom(999999) ) );
        ini_close();
        
        if ( Name == name ){
            return true;
            break;
        }
    }
}
return false;
