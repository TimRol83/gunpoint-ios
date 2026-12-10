if file_exists(global.ProgressFilename) { file_delete(global.ProgressFilename) }
ProgressFile=file_text_open_write(global.ProgressFilename)

//Things we'll need to know but won't load
SaveVariable(global.VersionNumber)
SaveVariable(global.NativeWidth)
SaveVariable(global.NativeHeight)

//Mission status
SaveVariable(global.IntroCompleted)
SaveVariable(global.OneCompleted)
SaveVariable(global.TwoCompleted)
SaveVariable(global.ThreeCompleted)
SaveVariable(global.FourCompleted)
SaveVariable(global.FiveCompleted)
SaveVariable(global.ActTwo1Completed)
SaveVariable(global.ActTwo2Completed)
SaveVariable(global.ActTwo3Completed)
SaveVariable(global.ActTwo4Completed)
SaveVariable(global.ActCorp1Completed)
SaveVariable(global.ActCorp2Completed)
SaveVariable(global.ActCorp3Completed)
SaveVariable(global.ActCorp4Completed)
SaveVariable(global.CorpGesslerBriefCompleted)
SaveVariable(global.CorpRookeBriefCompleted)
SaveVariable(global.ActPolice1Completed)
SaveVariable(global.ActPolice2Completed)
SaveVariable(global.ActPolice3Completed)
SaveVariable(global.ActPolice4Completed)
SaveVariable(global.ActPolice5Completed)
SaveVariable(global.ActThree1Completed)
SaveVariable(global.ActThree2Completed)
SaveVariable(global.Final)

//Mission stats
SaveVariable(global.CurrentMissionIndex)
SaveVariable(global.MissionsComplete)
for (i=0;i<global.MissionsComplete;i=i+1) {
    SaveVariable(global.MissionRoom[i])
    SaveVariable(global.MissionName[i])
    SaveVariable(global.MissionRating[i])  
    SaveVariable(global.MissionBadges[i])      
    SaveVariable(global.MissionTime[i])  
}

//Story conditionals
SaveVariable(global.FirstMissionTime)
SaveVariable(global.SeenAtDataSec)
SaveVariable(global.SeenByMayfield)
SaveVariable(global.SeenInTheRoom)
SaveVariable(global.GesslerKnowsAboutTracker)
SaveVariable(global.PlayerHasKilled)
SaveVariable(global.Knockouts)
SaveVariable(global.Kills)
SaveVariable(global.SidedWithRooke)
SaveVariable(global.HightowerDead)
SaveVariable(global.GesslerDead)

//Autosaves
SaveVariable(global.SaveTime[0])
SaveVariable(global.SaveTime[1])
SaveVariable(global.SaveTime[2])
       
//Settings
SaveVariable(global.CheatsEnabled)
SaveVariable(global.ControlSet)
SaveVariable(global.CursorKeys)
SaveVariable(global.Censorship)
SaveVariable(global.ColourBlind)
SaveVariable(global.ShowTooltips)
SaveVariable(global.ShowUseTips)
SaveVariable(global.ShowTutorials)
SaveVariable(global.CrosslinkHighlightEnabled)
SaveVariable(global.DescriptionsEnabled)
SaveVariable(global.MusicVolume)
SaveVariable(TimeFactor)
SaveVariable(global.HighlightObjectives)

//Player assets        
SaveVariable(global.Money)
SaveVariable(global.SpareUpgradePoints) 
SaveVariable(global.Power)
SaveVariable(global.PowerMax)
SaveVariable(global.SkipsLeft)
SaveVariable(JumpChargeTime)
SaveVariable(JumpStrengthMaxBase)

//Kit
SaveVariable(global.Gun)
SaveVariable(global.Bullets)
SaveVariable(global.Crosslink)
SaveVariable(global.CrosslinkCircuits) //Wirejack
SaveVariable(global.Transfuser)
SaveVariable(global.Gatecrasher)
SaveVariable(global.Deathfluke)
SaveVariable(global.Prankspasm)
SaveVariable(global.Longshot)
SaveVariable(global.Noisemaker)
SaveVariable(global.Hushcracker)

//Training
SaveVariable(global.EnforcersTrained)
SaveVariable(global.ProsTrained)

//Closer
SaveVariable("END")

file_text_close(ProgressFile)
