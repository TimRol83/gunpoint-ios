ScrollToBottom()

LineToSay=ChoiceLine[argument0] //This is a number

SayLineAt(LineToSay,"Me:") //Say the text at line number LineToSay

CheckChosenOptionConditionals()

Line[LineToSay]="" //Wipe this option so it's not offered again
Line[LineToSay+1]="" //And the address beneath it
