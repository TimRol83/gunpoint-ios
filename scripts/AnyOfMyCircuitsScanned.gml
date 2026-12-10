
    Result=false
    
    for (i=0;i<5;i=i+1) { 
    
      if instance_exists(global.TheCircuits[i]) {
    
          if argument0.Circuit[i]=true && global.TheCircuits[i].Scanned=true { //We're on this circuit and it's scanned
            Result=true
          }
          
      }
      
    }
    
    return Result
