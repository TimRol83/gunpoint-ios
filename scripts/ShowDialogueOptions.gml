for (i=1; i<=Options; i=i+1) { //If there are any options, for each option

    ChoiceBubble(ChoiceX,ChoiceY+(ChoiceGap*(i-1)),string(Prefix[i])+Line[ChoiceLine[i]])
    //Show the option in the usual position, plus an offset if it's not the first option. Prefix it with its number.    
    
}
