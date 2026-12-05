import re, sys, xml.etree.ElementTree as ET
p = "objects/oPlayer.object.gmx"
t = open(p).read()

hud_guard = """var _hud_now = false;
for (var _ti = 0; _ti &lt; 5; _ti++) {
    if (device_mouse_check_button(_ti, mb_left) || device_mouse_check_button_pressed(_ti, mb_left)) {
        var _gx = device_mouse_x_to_gui(_ti), _gy = device_mouse_y_to_gui(_ti);
        if ((_gx &lt; 275 &amp;&amp; _gy &gt; 435) || (_gx &gt; 640 &amp;&amp; _gy &gt; 435)) _hud_now = true;
    }
}
global._hud_touch = _hud_now;
if (!global._hud_touch)"""
t = t.replace("if (!global._hud_touch)", hud_guard)

new_zoom = """if (_zoomed) {
    var _vw = min(room_width, 1350), _vh = min(room_height, 600);
    var _cx = clamp(max(x + 250, room_width - _vw * 0.5), _vw * 0.5, max(_vw * 0.5, room_width - _vw * 0.5));
    var _cy = max(_vh * 0.5, room_height - _vh * 0.5);
    view_enabled = true; view_visible[0] = true; view_object[0] = noone;
    view_wview[0] = _vw; view_hview[0] = _vh;
    view_wport[0] = 2700; view_hport[0] = 1200;
    view_xview[0] = round(_cx - _vw * 0.5); view_yview[0] = round(_cy - _vh * 0.5);
} else { view_enabled = false; }"""

t = re.sub(r'if \(!variable_instance_exists\(id, "_cam_w"\)\).*?else \{ view_enabled = false; \}', new_zoom, t, count=1, flags=re.S)
open(p, "w").write(t)
ET.parse(p)
ok = ("view_object[0] = noone;" in open(p).read() and "_hud_now" in open(p).read())
print("OK:", ok)
sys.exit(0 if ok else 1)
