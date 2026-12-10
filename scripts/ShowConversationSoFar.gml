i=1

if room=Epilogue { ConwaysBlogTitle() }

while string(SaidLine[i])!="" { 
//Until we hit the piont we're at in the conversation, go through the lines so far dispalying them all

    TextMessageBubble(SaidLine[i],Speaker[i],LineY[i])
    if i=1 {TopLine=Top} 
    
    i=i+1

}

BottomLine=Bottom

ScrollToBottom()

Scrolling=true //Always let the player scroll, just jump to the bottom each time a new line is added
