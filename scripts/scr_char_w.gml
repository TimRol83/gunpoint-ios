var _c; _c=ord(argument1); if(_c<32||_c>126)return 0; if(!variable_global_exists("font_adv"))return 8; return ord(string_char_at(global.font_adv[argument0],_c-31))-40;
