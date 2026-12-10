Result=noone

if Circuit[0] && argument0.Circuit[0] { Result=global.TheCircuits[0] } else
if Circuit[1] && argument0.Circuit[1] { Result=global.TheCircuits[1] } else
if Circuit[2] && argument0.Circuit[2] { Result=global.TheCircuits[2] } else
if Circuit[3] && argument0.Circuit[3] { Result=global.TheCircuits[3] } else
if Circuit[4] && argument0.Circuit[4] { Result=global.TheCircuits[4] }

if (Result == noone || Result == 0) { Result = oCircuitBoxRed; }
return Result
