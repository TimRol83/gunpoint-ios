
        
            if argument0<=global.Power { 
                IconAlpha=0.7 
                IconText=argument2
            } else  { 
                IconAlpha=0.1 
                IconText=argument3
            } 
            IconX=BarRight-5
            IconY=IconY+35
            if abs(mouse_x-IconX)<15 && abs(mouse_y-IconY)<15 && !instance_exists(oGuidance) {
                oTutorial.ClosestThing=noone
                oTutorial.Text=IconText
                oTutorial.alarm[0]=1
                oTutorial.Priority=1
                IconAlpha=1
            }
            draw_sprite_ext(argument1,0,IconX,IconY,1,1,0,c_white,IconAlpha)      
 
