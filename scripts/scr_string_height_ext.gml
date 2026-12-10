var _s, _sep, _maxw, _fid, _lh, _lines, _cur, _word, _len, _i, _ch, _sw;
_s = string(argument0);
_sep = argument1;
_maxw = argument2;
_fid = global.cur_font;
if (_sep > 0) { _lh = _sep; } else { _lh = global.font_lh[_fid]; }
_lines = 1;
_cur = 0;
_word = 0;
_len = string_length(_s);
for (_i = 1; _i <= _len; _i += 1) {
    _ch = ord(string_char_at(_s, _i));
    if (_ch == 35) { _ch = 10; }
    if (_ch == 10 || _ch == 13) { _lines += 1; _cur = 0; _word = 0; }
    else if (_ch == 32) {
        _sw = scr_char_w(_fid, 32);
        if (_maxw > 0 && _cur + _word > _maxw) { _lines += 1; _cur = _word + _sw; } else { _cur += _word + _sw; }
        _word = 0;
    } else { _word += scr_char_w(_fid, _ch); }
}
if (_maxw > 0 && _cur + _word > _maxw) { _lines += 1; }
return _lines * _lh;
