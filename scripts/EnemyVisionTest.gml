if (!variable_instance_exists(id, "Type")) Type = "Normal";
if (!variable_instance_exists(id, "Range")) Range = 400;
CursorHesInFrontOfUs = ((image_xscale=1 && mouse_x > x) or (image_xscale=-1 && x > mouse_x))
CursorClearLineOfSight = !collision_line(x,y,mouse_x,mouse_y,oBlock,false,true)
CursorHesVisible = !position_meeting(mouse_x,mouse_y,oDarkness) or point_distance(x,y,mouse_x,mouse_y) < 50 
    
if Type="Sniper" {
    //Snipers see everything in the direction they're facing
    CursorHesInViewingRange = true
    CursorHesVisible=true
} else {
    CursorHesInViewingRange = (abs(x-mouse_x) > abs(y-mouse_y)) && (abs(x-mouse_x)<Range) //Right angle, within range
}

if Type!="Pro" {
    //Only non-pros care if someone's in their way
    CursorClearLineOfSight=CursorClearLineOfSight && !collision_line(x,y,mouse_x,mouse_y,oGunman,false,true) 
    CursorHesVisible=true
}

if CursorHesInFrontOfUs && CursorClearLineOfSight && CursorHesInViewingRange && CursorHesVisible { 

    cursor_sprite=sCursorRed                
}
