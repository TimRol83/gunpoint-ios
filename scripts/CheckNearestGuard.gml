if NearestGuard=noone { //If we haven't found any others
                    NearestGuard=ThisGuard //Then he's nearest so far
                } else { //If we have
                    if NearestGuard.Floor!=Floor && ThisGuard.Floor=Floor { //If we're on the right floor and they're not
                        NearestGuard=ThisGuard
                    } else if ThisGuard.Floor=Floor or NearestGuard.Floor!=Floor { //if we're on the right floor OR they're not
                        if point_distance(x,y,ThisGuard.x,ThisGuard.y) < point_distance(x,y,NearestGuard.x,NearestGuard.y) { //Is this one nearer?
                            NearestGuard=ThisGuard //He's the nearest so far
                        } //If not, no change
                    }
                }
