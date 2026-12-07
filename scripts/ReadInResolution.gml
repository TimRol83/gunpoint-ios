global.BorderFactorX = 2.5;
global.BorderFactorY = 2.5;
if file_exists(global.Documents+"Settings\Resolution.txt")=true {

    global.ResFile=file_text_open_read(global.Documents+"Settings\Resolution.txt")
    
    global.WindowWidth=real(file_text_read_string(global.ResFile))
    file_text_readln(global.ResFile)
    global.WindowHeight=real(file_text_read_string(global.ResFile))
    file_text_readln(global.ResFile)
    global.Fullscreen=real(file_text_read_string(global.ResFile))
    file_text_close(global.ResFile)

    if global.Fullscreen=1 {
        global.screenWidth=global.WindowWidth
        global.screenHeight=global.WindowHeight
    } else {
        global.screenWidth=global.NativeWidth
        global.screenHeight=global.NativeHeight    
    }
            
} else { //Never set a resolution file, default to something!
        
        oInventory.FirstBoot=true
        global.Fullscreen=0
        //When windowed, never pretend the screen is a res it's not.
        global.screenWidth=global.NativeWidth 
        global.screenHeight=global.NativeHeight
        //Safe starting settings
        global.WindowWidth=1024
    if (file_exists("Resolution.txt")) { var f=file_text_open_read("Resolution.txt"); global.WindowWidth=file_text_read_real(f); file_text_readln(f); global.WindowHeight=file_text_read_real(f); file_text_readln(f); global.Fullscreen=file_text_read_real(f); file_text_close(f); }
        global.WindowHeight=600
        
        with oInventory {
            Menu="Resolution"
            SaveResUndoInfo()
            ResChosen=false
            TryingARes=false
        }
        
    
}

SetRes()
