if Line[0]!="" {
    i=0
    do {
        Line[i]=Line[i+1]
        Speaker[i]=Speaker[i+1]
        i=i+1
    } until Line[i]=""
    NextFreeLine=NextFreeLine-1
}
TipShown=true
