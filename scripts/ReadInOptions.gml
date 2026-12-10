
    Options=0
    for (i=0;i<3;i=i+1) { //Read in options
        LookForOptionHere=argument0+1+(i*2)
        CheckOptionConditionals()
        if Line[LookForOptionHere]!="" { //It's safe to assume it's not 'Them' since we'll always leave space
            Options=Options+1
            ChoiceLine[Options]=LookForOptionHere //Store the address of the actual words
        }
    }
    
    Log(string(Options)+" options found.")
