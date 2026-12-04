var _s=string_replace_all(string(argument[0]),"#",chr(10)),_sep=argument[1],_maxw=argument[2],_fid=global.cur_font,_lh=(_sep>0)?_sep:global.font_lh[_fid],_lines=1,_cur=0,_word=0,_len=string_length(_s);
for(var _i=1;_i<=_len;_i++){var _ch=ord(string_char_at(_s,_i));
if(_ch==10||_ch==13){_lines++;_cur=0;_word=0;}
else if(_ch==32){var _sw=scr_char_w(_fid,32);if(_maxw>0&&_cur>0&&_cur+_word>_maxw){_lines++;_cur=_word+_sw;}else _cur+=_word+_sw;_word=0;}
else _word+=scr_char_w(_fid,_ch);}
if(_maxw>0&&_cur>0&&_cur+_word>_maxw)_lines++; return _lines*_lh;
