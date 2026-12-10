if room=Epilogue {    
    if LineToSay=14 {
        Choice0=1    
    } else if LineToSay=16 {
        Choice0=2    
    } else if LineToSay=18 {
        Choice0=3    
    } else if LineToSay=34 {
        Choice1=1
    } else if LineToSay=36 {
        Choice1=2
    } else if LineToSay=38 {
        Achieve("Dissonance")
        Choice1=3
    } else if LineToSay=54 {
        Choice1=4
    } else if LineToSay=56 {
        Choice1=5
    } else if LineToSay=58 {
        Achieve("Dissonance")
        Choice1=6
    } else if LineToSay=73 {
        Choice2=1
    } else if LineToSay=75 {
        Choice2=2
    } else if LineToSay=77 {
        Choice2=3
    } else if LineToSay=93 or LineToSay=113 {
        Choice2=4
    } else if LineToSay=95 or LineToSay=115 {
        Choice2=5
    } else if LineToSay=97 or LineToSay=117 {
        Choice2=6
    } else if LineToSay=137 {
        Choice3=1
    } else if LineToSay=139 {
        Choice3=2
    } else if LineToSay=141 {
        Choice3=3
    } else if LineToSay=157 {
        Choice4=1        
    } else if LineToSay=159 {
        Choice4=2        
    } else if LineToSay=161 {
        Choice4=3        
    } else if LineToSay=177 {
        Choice5=1        
    } else if LineToSay=179 {
        Choice5=2        
    } else if LineToSay=181 {
        Choice5=3
    } 
} else if room=ActTwo1Brief && global.Demo=true {

    if LineToSay=141 or LineToSay=143 or LineToSay=145 {
        BuyGame()
    }

} else if room=ActTwo3Debrief {

    if LineToSay=54 { Achieve("CollinsTruth") } else if LineToSay=56 { Achieve("CollinsAlmost") }

} else if room=ActCorp3Debrief {
    if LineToSay=18 { Achieve("IntexSympathiser") }
} else if room=ActPolice5Debrief && (global.SeenByMayfield=false or global.SeenInTheRoom=false) {
    if LineToSay=80 or LineToSay=82 {
        Achieve("Snark")
    }
}
