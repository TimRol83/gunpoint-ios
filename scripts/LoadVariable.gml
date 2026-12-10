if Abort=false {
    Variable=file_text_read_string(ProgressFile)
    if string(Variable)="END" { //Huh! Didn't expect that
        Abort=true
        return 0
    } else {
        file_text_readln(ProgressFile)
        return Variable
    }
}
