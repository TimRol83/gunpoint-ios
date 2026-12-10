    
    sound_play(aBlip)   
     
    SaidLine[NextLineToBeSaid]=Line[argument0] //Actually say it
    LineY[NextLineToBeSaid]=LineY[NextLineToBeSaid-1]+Spacer
    Speaker[NextLineToBeSaid]=argument1 //Tells Draw which side of the screen to put it.
    Scrolling=false
    
    if room=Epilogue { //In the epilogue, we save our choices for the website
        EpilogueChoice[NextLineToBeSaid]=argument0 //Store the address of the line
    }
    
    NextLineToBeSaid=NextLineToBeSaid+1 //Note that we've said one more line
    SaidLine[NextLineToBeSaid]="" //Need to define this so we can find the endpoint of this array without an error
    
    Log("Line said, heading to "+string(real(Line[argument0+1])))
    
    if (string_digits(string(Line[argument0+1])) != "") { GoToDialogueAt(real(Line[argument0+1])); } //Follow the address beneath the text we just said
    
