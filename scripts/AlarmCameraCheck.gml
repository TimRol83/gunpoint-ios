if instance_exists(global.CurrentSource) {
               if instance_exists(global.CurrentSource.LinkTarget) { //Did the source have a previous target?
                        if global.CurrentSource.LinkTarget.object_index=oAlarm { //Was it an alarm?
                            global.CurrentSource.LinkTarget.CameraCount=global.CurrentSource.LinkTarget.CameraCount-1 //Then tell taht alarm it's got one less Camera.
                            global.CurrentSource.LinkTarget.Reset=true
                        }
               }
}               
