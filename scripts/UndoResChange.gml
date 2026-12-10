global.screenWidth=global.OldScreenWidth
global.screenHeight=global.OldScreenHeight
global.WindowWidth=global.OldWindowWidth
global.WindowHeight=global.OldWindowHeight
global.Fullscreen=global.OldFullscreen

ChangingRes=true    

if room=Resolution { GoToRoom(Resolution) } else { GoToRoom(MissionInterface) }
