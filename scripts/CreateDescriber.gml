if global.Editing=true {exit}
//Create a description anchor at our true center - cursor will trigger description when close to this.
MyDescriber=instance_create(round((OutlineLeft+OutlineRight)/2),round((OutlineTop+OutlineBottom)/2),oDescriber)
//Tell it what to say
MyDescriber.MyDescription=argument0
MyDescriber.OutlineTop=OutlineTop
MyDescriber.OutlineBottom=OutlineBottom
MyDescriber.OutlineLeft=OutlineLeft
MyDescriber.OutlineRight=OutlineRight

LeftOffset=OutlineLeft-MyDescriber.x
RightOffset=OutlineRight-MyDescriber.x
TopOffset=OutlineTop-MyDescriber.y
BottomOffset=OutlineBottom-MyDescriber.y

MyDescriber.DescriberClock=0
MyDescriber.Parent=self.id
