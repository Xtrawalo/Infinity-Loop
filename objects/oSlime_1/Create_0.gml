movement_speed = 1.2
x_speed = 0;
y_speed = 0;


if(x_speed < 0) { // if slime is moving to the left

    image_xscale = 1 // make the sprite normal, what slime already looks like

} else if (x_speed > 0) { // but if he's moving to the right

    image_xscale = -1 // flip slime's sprite

}