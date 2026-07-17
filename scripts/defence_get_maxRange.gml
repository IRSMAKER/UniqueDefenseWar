/// @desc defence_get_maxRange( defence );
/// @arg defence

lisT = argument0;
maxrange = 0

if ( defence_size(lisT) > 0 ){
    
    i = 0;  
    for ( j=0; j<defence_size(lisT); j++ ){
    
        I  = defence_get_value( lisT, i );
        J = defence_get_value( lisT, j );
        
        if ( I.range <= J.range ){
        
            maxrange = J.range;
            i = j;

        } else {
        
            maxrange = I.range;
        }
    }
}
//show_message(maxrange);
return maxrange;
