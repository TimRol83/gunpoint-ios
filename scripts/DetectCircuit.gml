
if CircuitDetected=true or global.Editing=true { exit }
Anchor.image_index=0
NullTarget=oCircuitBoxRed
if instance_position(x,y,oGreenCircuit) { Circuit[1]=true; NullTarget=oCircuitBoxGreen;Anchor.image_index=1 }
if instance_position(x,y,oOrangeCircuit) { Circuit[2]=true; NullTarget=oCircuitBoxOrange;Anchor.image_index=2  }
if instance_position(x,y,oPinkCircuit) { Circuit[3]=true; NullTarget=oCircuitBoxPink;Anchor.image_index=3  }
if instance_position(x,y,oBlueCircuit) { Circuit[4]=true; NullTarget=oCircuitBoxBlue;Anchor.image_index=4  }

if !instance_position(x,y,oRedCircuit)  { //We're not specifically on the red one
    SecureCircuit=(Circuit[1] or Circuit[2] or Circuit[3] or Circuit[4])
    if SecureCircuit { Circuit[0]=false } 
}
    
CircuitDetected=true
