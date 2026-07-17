/// @desc defence_get_maxDamage( defence );
/// @arg defence

lisT = argument0;
total_amount = 0;
if ( defence_size(lisT) > 0 ){
    for ( i=0; i<defence_size(lisT); i++ ){
    
        def = defence_get_value( lisT, i );
        total_amount += def.upgrade_amount;
    }
}
return total_amount;

