Result=noone

if argument0.Circuit[1] { Result=global.TheCircuits[1] } else
if argument0.Circuit[2] { Result=global.TheCircuits[2] } else
if argument0.Circuit[3] { Result=global.TheCircuits[3] } else
if argument0.Circuit[4] { Result=global.TheCircuits[4] } else 
{ Result=global.TheCircuits[0] }

if (Result == noone || Result == 0) { Result = oCircuitBoxRed; }
return Result
