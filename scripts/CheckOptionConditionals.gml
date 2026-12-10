if room=Epilogue {

    if LookForOptionHere=38 or LookForOptionHere=58 { //We're about to say we killed more people than we avenged
        if global.Kills<2 { //But we didn't
            Line[LookForOptionHere]="" //Pretend this option isn't there
            Line[LookForOptionHere+1]=""
        }
    }
    
}
