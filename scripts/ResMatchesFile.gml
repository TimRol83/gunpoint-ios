if file_exists(global.Documents+"Settings\Resolution.txt") {

    ResYes=file_text_open_read(global.Documents+"Settings\Resolution.txt") //Open the file to remember the preference we're about to use

    ReadWidth=real(file_text_read_string(ResYes))
    file_text_readln(ResYes)
    ReadHeight=real(file_text_read_string(ResYes))

    file_text_close(ResYes)
    
    if ReadWidth!=global.screenWidth or ReadHeight!=global.screenHeight {
        return false
    } else {
        return true
    }
    
} else {

    return false
    
}

