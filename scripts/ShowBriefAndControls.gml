
    Top=PauseY-240
    Bottom=Top+495
    Left=PauseX-430
    Right=Left+752
    
    Margin=12
    
    BriefRight=PauseX-70
    BriefLeft=Left
    BriefBottom=Top+180

if room=MissionInterface {
    ThisBrief=""
    OptionTop=Top
    OptionLeft=BriefLeft
    OptionRight=BriefRight
    OptionHeight=36
    
    if global.Demo=true {
        
        if MenuOptionChosen("Buy the game (saves and quits)") { 
            BuyGame()
        }
    
    } else if directory_exists(working_directory + "\Extras\Soundtrack\") {

        if MenuOptionChosen("Open the soundtrack (saves and quits)") { 
                global.OpenSoundtrack=true
                QuitMode=true            
        }
    
    } else { //Do not own Special Edition
        
    /*
        if MenuOptionChosen("Special Edition extras (saves and goes to site)") { 
            global.ExitURL="http://www.gunpointgame.com" //Change to buy link later
            QuitMode=true            
        }
        */
    }
    
    if file_exists(working_directory + "\Extras\The Making of Gunpoint.mp4") {

        if MenuOptionChosen("Watch the Making of Gunpoint (saves and quits)") { 
                global.PlayMakingOf=true
                QuitMode=true            
        }
        
    } else {
    /*
        if MenuOptionChosen("Exclusive Edition extras (saves and goes to site)") {
            if global.Steam=true {
                global.ExitURL="http://www.gunpointgame.com"
            } else { 
                global.ExitURL="http://www.gunpointgame.com"
            }
            QuitMode=true            
        }
        */
    }
    
    if directory_exists(working_directory + "\Extras\Prototype Pack\") { //Exlusive extas that have no sale button if absent.

        if MenuOptionChosen("Play the Prototype Pack (saves and quits)") { 
                global.PlayPrototypes=true
                QuitMode=true            
        }

        if MenuOptionChosen("Join the Secret Beta Access List (saves and quits)") { 
                global.ExitURL=global.BetaListURL
                QuitMode=true            
        }
        
    }
    
} else { 
    ThisBrief=global.MissionBrief[global.CurrentMissionIndex] 
}
    
draw_set_color(c_black)
draw_set_alpha(0.5)

if ThisBrief!="" { draw_rectangle(BriefLeft,Top,BriefRight,BriefBottom,false) }

draw_rectangle(BriefLeft,BriefBottom+Margin,BriefRight,Bottom,false)

draw_set_color(c_white)
draw_set_alpha(1)
scr_set_halign(fa_left)

//Brief
scr_draw_text_ext(BriefLeft+Margin,Top-8,ThisBrief,-1,BriefRight-BriefLeft-2*Margin)

//Stats
if Violence!=-1 && ThisBrief!="" {

        draw_set_color(c_gray)
    scr_set_halign(fa_left)
    scr_draw_text_ext(BriefLeft+Margin,BriefBottom-44,"Kills: " + string(Violence/PunchMax) + "
Noise: " + string(Noise),-1,BriefRight-BriefLeft-2*Margin)

    scr_set_halign(fa_right)
    scr_draw_text_ext(BriefRight-Margin,BriefBottom-44,"Witnesses: " + string(Witnesses) +"
Time/Par: " + string(Time) + "s / " + string(TimeBest) +"s",-1,BriefRight-BriefLeft-2*Margin)

}

//Controls
draw_set_color(c_white)
scr_set_halign(fa_left)
scr_draw_text_ext(BriefLeft+Margin,BriefBottom+Margin+Margin,ControlWords,-1,BriefRight-BriefLeft-2*Margin)

draw_set_color(c_gray)
scr_set_halign(fa_right)
scr_draw_text_ext(BriefRight-Margin,BriefBottom+Margin+Margin,ControlKeys,-1,BriefRight-BriefLeft-2*Margin)
