
Sprite=argument0
BubbleText=argument1
//Width=argument2

if string(BubbleText)!="" && global.ShowTutorials=true { 
scr_set_font(fTutorial)

SpriteWidth=sprite_get_width(argument0)
SpriteHeight=sprite_get_height(argument0)

    Width=scr_string_width_ext(BubbleText,global.LineGap,global.MaxTextWidth)+global.TextMargin+SpriteWidth/2
    Height=scr_string_height_ext(BubbleText,global.LineGap,global.MaxTextWidth)*1.1
    Left=floor((view_xview[0]+view_wview[0]/2)-Width/2+SpriteWidth/4)
    Right=floor((view_xview[0]+view_wview[0]/2)+Width/2+10+SpriteWidth/4)
    Bottom=floor(view_yview[0]+view_hview[0])-15 //Bottom of the screen
    Top=Bottom-((SpriteHeight+Height)/2)
    draw_set_alpha(GuidanceAlpha/2)
   draw_set_color(c_black)
   draw_rectangle(Left,Bottom-SpriteHeight,Right,Bottom,false)
   draw_set_alpha(GuidanceAlpha)
   draw_sprite_ext(Sprite,0,floor(Left),floor(Bottom-SpriteHeight/2),1,1,0,c_white,GuidanceAlpha)
   draw_set_color(c_white)
   scr_draw_text_ext(floor(Left+15+(SpriteWidth/2)),floor(Top+5),BubbleText,global.LineGap,global.MaxTextWidth)
   
}
