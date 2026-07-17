///scr_wave(length,prec,color, obj, dir, xx, yy)
//This script calculates and draws where the laser is supposed to go using raycasting type collisions.

var length, precision, color;
length = argument0;     //the maximum length of the laser
precision = argument1;  //how precise the raycasting is. a smaller number is more precise but takes more memory
color = argument2
obj = argument3;
dir = argument4;
xx = argument5;
yy = argument6;

dis = 0;

draw_set_color(c_red);
draw_set_alpha(1);

//particles (not necessary)
dir = dir+180;

part_type_direction(Particle, dir-135, dir+225,0,0);
part_type_color1(Particle,color);
part_emitter_region(PartSystem,PartEmitter,x,x,y,y,ps_shape_line,0);
part_emitter_stream(PartSystem,PartEmitter,particle,5);


