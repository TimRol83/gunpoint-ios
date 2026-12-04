Rotation = 0;
NullTarget = noone;
OldDepth=depth
LinkTarget=noone
LinkSource=noone
NullTarget=noone
Activate=false
Broken=false
if global.Editing=false {
    Anchor=instance_create(x,y,oElectronics)
    Anchor.Device=self.id
} else {
    Anchor=noone
}
Rotation=0

Name="Device"
ConnectFromText="This device will activate"

Circuit[0]=true //assume red
Circuit[1]=false
Circuit[2]=false
Circuit[3]=false
Circuit[4]=false

CircuitSwitcher=noone
Detached=false
ImageIndex=0
Tolerance=5
CircuitDetected=false
