var _days_left = global.max_days - global.current_day + 1;
var _text = string(_days_left) + " Days Until ???";

draw_set_font(-1);
draw_set_halign(fa_left);
draw_set_valign(fa_top);

// slight random flicker in size for a creepy "unstable" feel
var _wobble = 1 + (sin(current_time / 150) * 0.05);

// draw a dark shadow copy first, offset slightly, for a bloody/ominous look
draw_set_color(c_black);
draw_text_transformed(22, 22, _text, _wobble * 2.5, _wobble * 2.5, 0);

// draw the main red text on top
draw_set_color(c_red);
draw_text_transformed(20, 20, _text, _wobble * 2.5, _wobble * 2.5, 0);