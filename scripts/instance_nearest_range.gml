/// @desc instance_nearest_range( obj, range )

tar = argument0;
ran = argument1;

if ( instance_exists(tar) ){
    
    for ( i=0; i<instance_number(tar); i++ ){
        
        temp_insT = instance_find( tar, i );
        
        if ( distance_to_object( temp_insT ) <= ran ){
            return temp_insT;
        } else {
            return noone;
        }
    }
} else {
    return noone;
}





