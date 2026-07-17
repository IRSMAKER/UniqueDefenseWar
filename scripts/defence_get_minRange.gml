/// @desc defence_get_minRange( defence );
/// @arg defence

lisT = argument0;
minrange = 0
if ( defence_size(lisT) > 0 ){
    
    i = 0;  
    for ( j=0; j<defence_size(lisT); j++ ){
    
        I  = defence_get_value( lisT, i );
        J = defence_get_value( lisT, j );
        
        if ( I.range >= J.range ){
        
            minrange = J.range;
            i = j;

        } else {
        
            minrange = I.range;
        }
    }
}
return minrange;
