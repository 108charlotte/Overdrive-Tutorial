movement_speed = 1

x_speed = 0 

y_speed = 0

if (!game_over) {

	if (keyboard_check(ord("D"))) { // if the d key is pressed 

	    x_speed = movement_speed // add the movement speed to the x_speed variable 

	} 

	if (keyboard_check(ord("A"))) { 

	    x_speed = -movement_speed 

	} 


	if (keyboard_check(ord("W"))) { 

	    y_speed = -movement_speed 

	} 


	if (keyboard_check(ord("S"))) { 

	    y_speed = movement_speed 

	}

	move_and_collide(x_speed, y_speed, oSolid)

	// new room logic
	if (points >= points_to_level) {
		new_room_width = room_width*1.5
		new_room_height = room_height*1.5
		new_room_items *= 1.5
		points_to_level *= 1.5
	
		room_set_width(room, new_room_width)
		room_set_height(room, new_room_height)
	
		movement_speed += 0.25
		enemy_spawn_cap += 1
		enemy_speed += 0.15
	
		level += 1
	
		var i = 0
	    repeat (enemy_spawn_cap) {
	        var spawn_x = random_range(32, new_room_width  - 32)
	        var spawn_y = random_range(32, new_room_height - 32)
	        instance_create_layer(spawn_x, spawn_y, "Instances", oEnemy)
	    }
	
		var j = 0
	    repeat (new_room_items) {
	        var spawn_x = random_range(32, new_room_width  - 32)
	        var spawn_y = random_range(32, new_room_height - 32)
	        instance_create_layer(spawn_x, spawn_y, "Instances", oItem)
	    }
	}

	if (points < 0) {
		game_over = true
	}
} else if (keyboard_check_pressed(ord("R"))){
	game_restart()
}