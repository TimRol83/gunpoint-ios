Result=false
Object=argument0
Margin=20
if instance_exists(Object) {
  if mouse_x>Object.bbox_left-Margin and
    mouse_x<Object.bbox_right+Margin and
    mouse_y>Object.bbox_top-Margin and
    mouse_y<Object.bbox_bottom+Margin {
    Result=true
  }
}
return Result
