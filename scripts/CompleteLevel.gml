if room=Intro { global.FirstMissionTime=floor(oRatings.Time)+1 }
global.LevelComplete=false
if room!=MissionInterface { sound_play(aSubway) }
transition_kind=21
global.Brief=""
global.HasCrosslink=true; global.HasWirejack=true; global.HasDropshot=true; global.HasGatecrashers=true; global.HasLongshot=true;
var _nxt = ActOne2;
if (room == Intro || room == IntroFlashback) _nxt = ActOne1;
else if (room == ActOne1) _nxt = ActOne2;
else if (room == ActOne2) _nxt = ActOne3;
else if (room == ActOne3) _nxt = ActOne4;
else if (room == ActOne4) _nxt = ActOne5;
else if (room == ActOne5) _nxt = ActCorp1;
else if (room == ActCorp1) _nxt = ActCorp2;
else if (room == ActCorp2) _nxt = ActCorp3;
else if (room == ActCorp3) _nxt = ActCorp4;
else if (room == ActCorp4) _nxt = ActPolice1;
else if (room == ActPolice1) _nxt = ActPolice2;
else if (room == ActPolice2) _nxt = ActPolice3;
else if (room == ActPolice3) _nxt = ActPolice4;
else if (room == ActPolice4) _nxt = ActPolice5;
else if (room == ActPolice5) _nxt = ActTwo1;
else if (room == ActTwo1) _nxt = ActTwo2;
else if (room == ActTwo2) _nxt = ActTwo3;
else if (room == ActTwo3) _nxt = ActTwo4;
else if (room == ActTwo4) _nxt = ActThree1;
else if (room == ActThree1) _nxt = ActThree2;
else if (room == ActThree2) { Achieve("Complete"); _nxt = Epilogue; }
else if (room == ActThreeJackson || room == ActThreeRooke) _nxt = Epilogue;
GoToRoom(_nxt);
EndLevelLog()
