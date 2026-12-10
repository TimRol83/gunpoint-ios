
NewLaptop=true
if room=TryHushcracker {
    if global.HushcrackerLaptop=true {
        NewLaptop=false
    } else {
        global.HushcrackerLaptop=true
    }
}
if room=TryLongshot {
    if global.LongshotLaptop=true {
        NewLaptop=false
    } else {
        global.LongshotLaptop=true
    }
}
if room=TryPrankspasm {
    if global.PrankspasmLaptop=true {
        NewLaptop=false
    } else {
        global.PrankspasmLaptop=true
    }
}
if room=TryResolver {
    if global.ResolverLaptop=true {
        NewLaptop=false
    } else {
        global.ResolverLaptop=true
    }
}

if NewLaptop=true { 
    IncrementStat("Laptops")
}
