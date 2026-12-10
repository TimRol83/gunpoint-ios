ResYes=file_text_open_write(global.Documents+"Settings\Resolution.txt") //Open the file to remember the preference we're about to use

file_text_write_string(ResYes,string(global.WindowWidth))
file_text_writeln(ResYes)
file_text_write_string(ResYes,string(global.WindowHeight))
file_text_writeln(ResYes)
file_text_write_string(ResYes,string(global.Fullscreen))

file_text_close(ResYes)
