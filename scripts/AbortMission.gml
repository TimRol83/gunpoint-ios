
            //UnloadAllLoops() //Think this is not needed now
            if oPlayer.GadgetTest=true {
                    RestoreOwnedGadgets()
                    oPlayer.GadgetTest=false
                    GoToRoom(MissionInterface)
            } else {
                game_load(global.Documents+"Savegames\Missions.gun")
            }
