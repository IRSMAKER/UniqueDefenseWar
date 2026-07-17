/// @desc collision_to_mouse( x1, y1, x2, y2 )

xx1 = argument0;
yy1 = argument1;
xx2 = argument2;
yy2 = argument3;

if ( mouse_x > xx1 && mouse_x < xx2 && mouse_y > yy1 && mouse_y < yy2 ){
    return true;
} else {
    return false;
}
