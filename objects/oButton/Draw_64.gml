// Set the font
draw_set_font(Font1_1);

// Text to display
var mystring = "START";

// Define text and position
var text = "START";
var text_x = 620;
var text_y = 460;

// Calculate width and height
var txt_w = string_width(text);
var txt_h = string_height(text);

// Draw the text
draw_set_font(Font1_1);
draw_text(text_x, text_y, text);

// Check if mouse clicks the text
if (mouse_check_button_pressed(mb_left)) {
    if (mouse_x > text_x && mouse_x < text_x + txt_w &&
        mouse_y > text_y && mouse_y < text_y + txt_h) {
        room_goto(Room1);
    }
}
