
    if Scrolling=false && Bottom > LineYMax {
        for (j=1; j<NextLineToBeSaid; j=j+1) {
            LineY[j]=LineY[j]-(Bottom-LineYMax)-10
        }
    }
