if key_right=vk_right {

key_right   = ord('D')
key_left    = ord('A')
key_up      = ord('W')
key_down    = ord('S')

pan_right   = vk_right
pan_left    = vk_left
pan_up      = vk_up
pan_down    = vk_down

global.CursorKeys=false
global.ControlSet="W, A, S, D"

} else {

key_right   = vk_right
key_left    = vk_left
key_up      = vk_up
key_down    = vk_down

pan_right   = ord('D')
pan_left    = ord('A')
pan_up      = ord('W')
pan_down    = ord('S')

global.CursorKeys=true
global.ControlSet="Cursor keys"


}
