Result=false
Object=argument0
Margin=10
if instance_exists(Object) {
  if mouse_x>Object.OutlineLeft-Margin and
    mouse_x<Object.OutlineRight+Margin and
    mouse_y>Object.OutlineTop-Margin and
    mouse_y<Object.OutlineBottom+Margin {
    Result=true
  }
}
return Result
