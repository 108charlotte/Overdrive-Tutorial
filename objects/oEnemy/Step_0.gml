enemy_speed = 0.3

if (cooldown > 0) {
	cooldown -= 1
}

mp_potential_step(oPlayer.x, oPlayer.y, enemy_speed, false)
if (place_meeting(x, y, oPlayer) && cooldown == 0) {
    oPlayer.points -= 0.5
	cooldown = 60
}