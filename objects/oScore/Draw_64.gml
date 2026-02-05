// Set the font
draw_set_font(Font1_1);

// Combine text and score
var mystring = "Score: " + string(myscore);

// Draw at top-left corner (10 pixels from left, 10 from top)
draw_text(550,480,mystring);