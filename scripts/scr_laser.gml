///scr_laser(length,prec,color, obj, dir, xx, yy)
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

draw_set_color(c_red)
draw_set_alpha(1)

//for loop to check for collisions
for(i=0; (i<length); i+=precision) {
    if (!collision_point(xx+lengthdir_x(i,dir),yy+lengthdir_y(i,dir),enemy_parent,1,1)) {
        dis = i     //as long as the laser doesn't hit, it changes the length
    } else  {
        break;      //otherwise it exits the loop
    }
}

//two sets of coords of where the laser ends
xx1 = xx+lengthdir_x(dis,dir)
yy1 = yy+lengthdir_y(dis,dir)
xx2 = xx+lengthdir_x(dis+precision,dir)
yy2 = yy+lengthdir_y(dis+precision,dir)

//draw laser between coords
draw_laser(xx,yy,xx2,yy2,4,color)

//particles (not necessary)
dir = dir+180;

part_type_direction(Particle, dir-90, dir+90,0,0);
part_type_color1(Particle,color);
part_emitter_region(PartSystem,PartEmitter,xx1,xx1,yy1,yy1,0,0);
part_emitter_burst(PartSystem,PartEmitter,Particle,1);

