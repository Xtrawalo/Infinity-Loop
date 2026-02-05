movement_speed = 1
x_speed = 0;
y_speed = 0;


if(x_speed < 0) { // if heidi is moving to the left

    image_xscale = 1 // make the sprite normal, what heidi already looks like

} else if (x_speed > 0) { // but if shes moving to the right

    image_xscale = -1 // flip heidi's sprite

}

// Track which coin should be collected next
current_coin = 1;

// Show first coin
with (oCoin_1) visible = true;

game_over = false; // initially the game is running
