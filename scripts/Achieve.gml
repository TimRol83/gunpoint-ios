if Steam_UserStats_GetAchievement(argument0) = 0 && oPlayer.GadgetTest=false && global.Demo=false && global.Steam=true { //see if it's been unlocked yet
    Steam_UserStats_SetAchievement(argument0)
    if global.LastAchievement!=argument0 {
        if !sound_isplaying(aAchieve) && oInventory.alarm[2]=-1 { 
            sound_play(aAchieve) 
            oInventory.alarm[2]=30
        }    
        if argument0="GesslerPunch" or argument0="GesslerPunchDeath" or argument0="GesslerShot" or argument0="GesslerDryFire" or argument0="GesslerFall" or argument0="GesslerSurrender" or argument0="GesslerGatecrash" argument0="GesslerDoorbash" {
            IncrementStat("GesslerDeaths")
        }
    }
    global.LastAchievement=argument0
}
