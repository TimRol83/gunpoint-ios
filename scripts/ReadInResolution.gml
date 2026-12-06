global.WindowWidth = display_get_width();
global.WindowHeight = display_get_height();
if (global.WindowWidth <= 0) { global.WindowWidth = 1334; global.WindowHeight = 750; }
global.Fullscreen = 1;
global.screenWidth = global.WindowWidth;
global.screenHeight = global.WindowHeight;
global.ScreenWidth = global.WindowWidth;
global.ScreenHeight = global.WindowHeight;
global.AspectRatio = global.WindowWidth / global.WindowHeight;
