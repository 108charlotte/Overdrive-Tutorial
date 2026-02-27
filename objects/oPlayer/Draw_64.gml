draw_set_font(font)
draw_set_halign(fa_left)
draw_set_valign(fa_top)
draw_set_color(c_black)

draw_text(10, 10, "Points: " + string(points))
draw_text(240, 10, "Level: " + string(level))

if (game_over) {
    draw_set_halign(fa_center)
    draw_set_color(c_red)
    draw_text(display_get_width()/2, display_get_height()/2 - 60, "Game over")
    
    draw_set_color(c_white)
    draw_text(display_get_width()/2, display_get_height()/2, "Press R to Restart")
    
    draw_set_halign(fa_left)
}
