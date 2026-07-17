/// @desc defence_setup( defence, x, y, target )
/// @arg xx
/// @arg yy
/// @arg target

irs   = argument0;
xx    = argument1;
yy    = argument2;
target = argument3;

if ( ds_exists( irs, ds_type_list ) ){

    left_space_lim = 0;
    size = defence_size( irs );
    half = round(size/2);
    max_r = defence_get_maxRange( irs );
    if ( size > 0 ){
        main = defence_get_value( irs, 0 );
        if ( point_in_circle( target.x, target.y, main.x, main.y, max_r+(max_r/2) ) ){
            for ( i=0; i < size; i++ ){
                
                obj = defence_get_value( irs, i );
                dist = point_distance( x, y, target.x, target.y );
                dist2 = point_distance( obj.x, obj.y, target.x, target.y );
                spacing = obj.sprite_height-24;
                if spacing < 32 spacing = 32;
                if ( obj != main ){
                     if ( dist < size*17 && dist2 < 128 ){
                        obj.x = target.x + lengthdir_y( 64 , (main.image_angle+45)+i*spacing );
                        obj.y = target.y - lengthdir_x( 64 , (main.image_angle+45)+i*spacing );
                     } else 
                     if ( dist < size*17 && dist2 > 128 or dist > size*17 ){
                        if ( i <= half ){
                            obj.x = xx + lengthdir_y( i*spacing , obj.image_angle );
                            obj.y = yy - lengthdir_x( i*spacing , obj.image_angle );
                        } else {
                            obj.x = xx - lengthdir_y( (i-half)*spacing , obj.image_angle );
                            obj.y = yy + lengthdir_x( (i-half)*spacing , obj.image_angle );
                        }
                     }
                }
                 
                with obj {
                    target = other.target;
                    in_defence = true;
                    image_angle = point_direction( x, y, target.x, target.y );
                }
                
                if ( obj = main ){
                    main.x = xx;
                    main.y = yy;
                }
            }
        } 
    } 
}
    
    
