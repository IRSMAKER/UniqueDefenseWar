/// @desc defence_file_return( name )

naMe2 = argument0;

if ( EXTERNAL_DEFENCES > 0 ){

    Name = "";
    
    for ( i=0; i < EXTERNAL_DEFENCES; i++ ){
    
        ini_open( working_directory + 'mydefence' + string(i) + '.sav' );
            Name = ini_read_string( "NAME", "name", string( irandom(999999) ) );
        ini_close();
        
        if ( Name == naMe2 ){
            return i;
            break;
        }
    }
}
return -1;
