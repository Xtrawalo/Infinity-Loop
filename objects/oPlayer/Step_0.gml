// --- Movement ---
x_speed = 0;
y_speed = 0;


with (oSquare) visible = false
with (oTitle_1) visible = false
with (oScore) visible = false
with (oPlayer) visible = true
with (oSlime) visible = true

if (keyboard_check(ord("D"))) x_speed = movement_speed;
if (keyboard_check(ord("A"))) x_speed = -movement_speed;
if (keyboard_check(ord("W"))) y_speed = -movement_speed;
if (keyboard_check(ord("S"))) y_speed = movement_speed;

move_and_collide(x_speed, y_speed, oSolid)

// Destroy current coin if touching player
var c;
if (current_coin > 4) {
    current_coin = 1;
}
if (current_coin == 1) c = instance_place(x, y, oCoin_1);
else if (current_coin == 2) c = instance_place(x, y, oCoin_2);
else if (current_coin == 3) c = instance_place(x, y, oCoin_3);
else if (current_coin == 4) c = instance_place(x, y, oCoin_4);


if (c != noone) {
    c.visible = false;       // hide the current coin
    with (oScore) {
        myscore += 1;           // increment score inside oScore
    }
    current_coin += 1;       // go to the next coin
	}


// Show only the current coin
with (oCoin_1) visible = (other.current_coin == 1);
with (oCoin_2) visible = (other.current_coin == 2);
with (oCoin_3) visible = (other.current_coin == 3);
with (oCoin_4) visible = (other.current_coin == 4);

slime = instance_place(x, y, oSlime);
if (slime >= 100 ) {
    // Show game over objects
    with (oSquare) visible = true;
    with (oTitle_1) visible = true;
    with (oScore) visible = true;
	with (oPlayer) visible = false;
	with (oSlime) visible = false;
	if (keyboard_check(ord("D"))) x_speed = 0;
if (keyboard_check(ord("A"))) x_speed = 0;
if (keyboard_check(ord("W"))) y_speed = 0;
if (keyboard_check(ord("S"))) y_speed = 0;
	
}



