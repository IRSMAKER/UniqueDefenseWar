/// @desc defence_add( defence, obj, level, draw_base)
/// @arg defence
/// @arg obj
/// @arg level

name = argument0;
obj = argument1;
level = argument2;
base = argument3;

inst = instance_create( guix(50), guiy(50), obj );
inst.upgrade_level = level;
inst.draw_base = base;
if ( base ){
    inst.depth = 1;
} else {
    inst.depth = 0;
}

ds_list_add( name, inst );

return inst;
