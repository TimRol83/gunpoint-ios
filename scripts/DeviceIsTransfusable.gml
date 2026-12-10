Result=false

if argument0.Circuit[0] { if global.TheCircuits[0].Scanned=true {Result=true} } else
if argument0.Circuit[1] { if global.TheCircuits[1].Scanned=true {Result=true} } else
if argument0.Circuit[2] { if global.TheCircuits[2].Scanned=true {Result=true} } else
if argument0.Circuit[3] { if global.TheCircuits[3].Scanned=true {Result=true} } else
if argument0.Circuit[4] { if global.TheCircuits[4].Scanned=true {Result=true} } else

//We're assuming that if you're on a circuit, the box exists - or checking Scanned will error

return Result
