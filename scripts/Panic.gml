if State="Pinned" or State="Unconscious" or State="Dead" or Type="Sniper" {exit}

if Type="Gessler" {
        State="Guarding"
        sprite_index=sGesslerSurrender
        hspeed=0
        Mobility=true
} else if Mobility=true {
    sprite_index=ShootingSprite

    image_speed=0
    
    image_index=0    

    hspeed=0

    State="Panic"

    alarm[2]=20 
    
    PanicCount=2
}
