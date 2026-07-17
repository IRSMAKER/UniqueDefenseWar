/// @desc display_set_resolution( string eg "800x600" )

str = argument0;
width  = "";
height = "";
got_w = false;

for ( i=1; i<=string_length(str); i++ ){

    if ( string_char_at( str, i ) != "x" && !got_w ){
        width += string_char_at( str, i );
    } else {
        got_w = true;
    }
    if ( got_w && string_char_at( str, i ) != "x" ){
        height += string_char_at( str, i );
    }
}

display_set_gui_size( real(width), real(height) );

