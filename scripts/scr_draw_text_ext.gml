texture_set_interpolation(true);
var _lsc, _x0, _y0, _s, _sep, _maxw, _fid, _spr, _lh, _col, _alp, _yy, _tot_h, _lines, _lc, _cur, _word, _len, _i, _cs, _ch, _sw, _l, _ln, _xx, _lw, _k, _cc;
_lsc = 1.0;
_x0 = argument0; _y0 = argument1; _s = string(argument2); _sep = argument3; _maxw = argument4;
if (_s == "" && _y0 > 498) { exit; }
_fid = global.cur_font;
_spr = global.font_spr[_fid];
if (_sep > 0) { _lh = _sep; } else { _lh = global.font_lh[_fid]; }
_col = draw_get_color();
_alp = draw_get_alpha();
_yy = _y0;
_tot_h = scr_string_height_ext(_s, _sep, _maxw);
if (global.cur_valign == fa_middle) { _yy -= _tot_h * 0.5; } else if (global.cur_valign == fa_bottom) { _yy -= _tot_h; }
_lines[0] = ""; _lc = 0; _cur = ""; _curw = 0; _word = ""; _wordw = 0; _len = string_length(_s);
for (_i = 1; _i <= _len; _i += 1) {
    _cs = string_char_at(_s, _i); _ch = ord(_cs);
    if (_ch == 35) { _ch = 10; }
    if (_ch == 10 || _ch == 13) { _lines[_lc] = _cur + _word; _lc += 1; _cur = ""; _curw = 0; _word = ""; _wordw = 0; }
    else if (_ch == 32) {
        _sw = scr_char_w(_fid, 32);
        if (_maxw > 0 && _curw > 0 && _curw + _wordw > _maxw) { _lines[_lc] = _cur; _lc += 1; _cur = _word + " "; _curw = _wordw + _sw; }
        else { _cur += _word + " "; _curw += _wordw + _sw; }
        _word = ""; _wordw = 0;
    } else { _word += _cs; _wordw += scr_char_w(_fid, _ch); }
}
if (_maxw > 0 && _curw > 0 && _curw + _wordw > _maxw) { _lines[_lc] = _cur; _lc += 1; _lines[_lc] = _word; _lc += 1; } else { _lines[_lc] = _cur + _word; _lc += 1; }
for (_l = 0; _l < _lc; _l += 1) {
    _ln = _lines[_l]; _xx = _x0; _lw = scr_string_width(_ln);
    if (global.cur_halign == fa_center) { _xx -= _lw * 0.5; } else if (global.cur_halign == fa_right) { _xx -= _lw; }
    for (_k = 1; _k <= string_length(_ln); _k += 1) {
        _cc = ord(string_char_at(_ln, _k));
        if (_cc >= 32 && _cc <= 126) { draw_sprite_ext(_spr, _cc - 32, _xx, _yy, _lsc, _lsc, 0, _col, _alp); _xx += scr_char_w(_fid, _cc); }
    }
    _yy += _lh;
}
