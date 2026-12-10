scr_set_font(fConsolas);

    Top=PauseY-240
    Bottom=Top+490
    Left=PauseX-430
    Right=Left+752
    
    Margin=12

    OptionHeight=60    
    OptionTop=Bottom-OptionHeight-30
    OptionBottom=Bottom-30
    OptionLeft=Left+185
    OptionRight=Right-185
    
draw_set_color(c_white)
draw_set_alpha(0.5)

draw_rectangle(Left,Top,Right,Bottom,false)

draw_set_color(c_white)
draw_set_alpha(1)
scr_set_halign(fa_left)

scr_draw_text_ext(Left+Margin,Top+Margin,oInventory.LaptopText,-1,Right-Left-(Margin*2))

        
if MenuOptionChosen("Copy and close") or mouse_check_button_released(mb_left) or keyboard_check_released(vk_space) or keyboard_check_released(vk_enter) or keyboard_check_released(vk_escape) {
    oInventory.LaptopText=""
    Unpause()
    CloseLaptop()
}

