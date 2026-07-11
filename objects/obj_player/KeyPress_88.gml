var _checkX = x + (lastXDirection * 16);
var _ore = instance_place(_checkX, y, obj_ore);

if (_ore != noone) {
    with (_ore) {
        hits_left -= 1;
        if (hits_left <= 0) {
            global.ore_count += 1;
			show_debug_message("Ore count: " + string(global.ore_count));
            instance_destroy();
        }
    }
}