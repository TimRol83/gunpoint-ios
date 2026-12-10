
if global.HighlightObjectives=true {

HalfHeight=10
Length=20
draw_set_color(c_white)
draw_set_alpha(0.8)

if Direction="Right" {
    draw_triangle(x,y,x-Length,y-HalfHeight,x-Length,y+HalfHeight,false)
} else if Direction="Left" {
    draw_triangle(x,y,x+Length,y-HalfHeight,x+Length,y+HalfHeight,false)
} else if Direction="Up" {
    draw_triangle(x,y,x-HalfHeight,y+Length,x+HalfHeight,y+Length,false)
} else if Direction="Down" {
    draw_triangle(x,y,x-HalfHeight,y-Length,x+HalfHeight,y-Length,false)
}

}
