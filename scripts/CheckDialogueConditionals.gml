//Here, we check to see if we're on a special line in a special conversation that depends on some variable resulting 
//from the player's behaviour. If we are, we skip the normal response line and go to the next one.

if room=ActPolice2Debrief {
    if TheirLine=18 { //We sent Mayfield the real DataSec footage
        if global.SeenAtDataSec=false { //But were never seen there
            TheirLine=22 //Skip to the alternate line
            Achieve("CoverUp")
        } else {
            global.SeenByMayfield=true
        }
    } else if TheirLine=26 {
            Achieve("CoverUp")
    }
} else if room=ActPolice5Debrief && (global.SeenByMayfield=false or global.SeenInTheRoom=false) {
    if TheirLine=58 { //Mayfield's telling us he'll be slow to respond
        global.GesslerPoliceTime=120
    } else if TheirLine=18 {
        Achieve("CleanRecord")
    }
} else if room=ActCorp3Debrief {
    if TheirLine=26 { //We told Gessler about the fake prototype
        global.GesslerKnowsAboutTracker=true
    }
} else if room=Epilogue {
    if TheirLine=30 { //We're about to say he's being arrested
        if global.GesslerDead=false {
            Event1=1
        } else {
            Event1=2
            TheirLine=50 //Say he's dead
        }
    } else if TheirLine=69 {//We're about to say we sided with Jackson 
    
        if global.SidedWithRooke=false { 
            Event2=1
        } else { //but we didn't
            if global.HightowerDead=false {
                Event2=2
                TheirLine=89
            } else {
                Event2=3
                TheirLine=109
            }
        }
    }
    
} else if room=CorpRookeBrief {
    Achieve("RookeSympathiser")
}
