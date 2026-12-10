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
        global.WindowWidth=1600
        global.WindowHeight=900
        
        with oInventory {
            Menu="Resolution"
            SaveResUndoInfo()
            ResChosen=false
            TryingARes=false
        }
        
    
}

SetRes()
