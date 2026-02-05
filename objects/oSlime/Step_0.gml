var p = instance_nearest(x, y, oPlayer);

if (p != noone) {
    var spd = 1.1; // slime speed
    var dir = point_direction(x, y, p.x, p.y);

    var xs = lengthdir_x(spd, dir);
    var ys = lengthdir_y(spd, dir);

    move_and_collide(xs, ys, oSolid);
}

