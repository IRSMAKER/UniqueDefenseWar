/// @desc collision_to_mousegui( x1, y1, x2, y2 )

xx1 = argument0;
yy1 = argument1;
xx2 = argument2;
yy2 = argument3;
mousex = device_mouse_x_to_gui(0);
mousey = device_mouse_y_to_gui(0);

if ( mousex > xx1 && mousex < xx2 && mousey > yy1 && mousey < yy2 ){
    return true;
} else {
    return false;
}
