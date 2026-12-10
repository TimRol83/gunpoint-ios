Abort=false
LoadingASavegame=false

ProgressFile=file_text_open_read(global.ProgressFilename)

//Must do these before the ifs, because if we don't read one of them in, we won't progress the right number of lines.
SavedVersionNumber=real(LoadVariable())
SavedNativeWidth=real(LoadVariable())
SavedNativeHeight=real(LoadVariable())

//Do we have a compatible save to load?
if global.NativeWidth=SavedNativeWidth && global.NativeHeight=SavedNativeHeight { //Screens match
    if global.VersionNumber=SavedVersionNumber && global.CheatsEnabled=false { //Same version, and not in dev mode
        if file_exists(global.Documents+"Savegames\Latest.gun") { //Savegame exists
            file_text_close(ProgressFile)
            game_load(global.Documents+"Savegames\Latest.gun")
            LoadingASavegame=true
            exit
        }
    }
}

//Level status
global.IntroCompleted=real(LoadVariable())
global.OneCompleted=real(LoadVariable())
global.TwoCompleted=real(LoadVariable())
global.ThreeCompleted=real(LoadVariable())
global.FourCompleted=real(LoadVariable())
global.FiveCompleted=real(LoadVariable())
global.ActTwo1Completed=real(LoadVariable())
global.ActTwo2Completed=real(LoadVariable())
global.ActTwo3Completed=real(LoadVariable())
global.ActTwo4Completed=real(LoadVariable())
global.ActCorp1Completed=real(LoadVariable())
global.ActCorp2Completed=real(LoadVariable())
global.ActCorp3Completed=real(LoadVariable())
global.ActCorp4Completed=real(LoadVariable())
global.CorpGesslerBriefCompleted=real(LoadVariable())
global.CorpRookeBriefCompleted=real(LoadVariable())
global.ActPolice1Completed=real(LoadVariable())
global.ActPolice2Completed=real(LoadVariable())
global.ActPolice3Completed=real(LoadVariable())
global.ActPolice4Completed=real(LoadVariable())
global.ActPolice5Completed=real(LoadVariable())
global.ActThree1Completed=real(LoadVariable())
global.ActThree2Completed=real(LoadVariable())
global.Final=real(LoadVariable())

//Mission stats
global.CurrentMissionIndex=real(LoadVariable())
global.MissionsComplete=real(LoadVariable())
for (i=0;i<global.MissionsComplete;i=i+1) {
    global.MissionRoom[i]=real(LoadVariable()) //Room ids are actually numbers
    global.MissionName[i]=string(LoadVariable())
    global.MissionBrief[i]="" //Can't load this one in, it's multi-line. But store a blank so we don't hit an array error.
    global.MissionRating[i]=string(LoadVariable())  
    global.MissionBadges[i]=string(LoadVariable())      
    global.MissionTime[i]=string(LoadVariable())    
}
AddNullsToMissionArrays()

//Story conditionals
global.FirstMissionTime=real(LoadVariable())
global.SeenAtDataSec=real(LoadVariable())
global.SeenByMayfield=real(LoadVariable())
global.SeenInTheRoom=real(LoadVariable())
global.GesslerKnowsAboutTracker=real(LoadVariable())
global.PlayerHasKilled=real(LoadVariable())
global.Knockouts=real(LoadVariable())
global.Kills=real(LoadVariable())
global.SidedWithRooke=real(LoadVariable())
global.HightowerDead=real(LoadVariable())
global.GesslerDead=real(LoadVariable())

//Autosaves
global.SaveTime[0]=real(LoadVariable())
global.SaveTime[1]=real(LoadVariable())
global.SaveTime[2]=real(LoadVariable())
       
//Settings
global.CheatsEnabled=real(LoadVariable())
global.ControlSet=string(LoadVariable()) //String!
TempKeys=real(LoadVariable())
if global.CursorKeys!=TempKeys { //If they're different, we need to actually change controls, not just the flag
    SwitchControls()
} //If they're already same, do nothing
global.Censorship=real(LoadVariable())
global.ColourBlind=real(LoadVariable())
global.ShowTooltips=real(LoadVariable())
global.ShowUseTips=real(LoadVariable())
global.ShowTutorials=real(LoadVariable())
global.CrosslinkHighlightEnabled=real(LoadVariable())
global.DescriptionsEnabled=real(LoadVariable())
global.MusicVolume=real(LoadVariable())
NopeToTimeFactor=real(LoadVariable()) //Disabling this one for now, we're not using it and things go haywire if we do
global.HighlightObjectives=real(LoadVariable())

//Player assets        
global.Money=real(LoadVariable())
global.SpareUpgradePoints=real(LoadVariable()) 
global.Power=real(LoadVariable())
global.PowerMax=real(LoadVariable())
global.SkipsLeft=real(LoadVariable())
JumpChargeTime=real(LoadVariable())
JumpStrengthMaxBase=real(LoadVariable())

//Kit
global.Gun=real(LoadVariable())
global.Bullets=real(LoadVariable())
global.Crosslink=real(LoadVariable())
global.CrosslinkCircuits=real(LoadVariable()) //Wirejack
global.Transfuser=real(LoadVariable())
global.Gatecrasher=real(LoadVariable())
global.Deathfluke=real(LoadVariable())
if global.Deathfluke>1 { global.Deathfluke=1 }
global.Prankspasm=real(LoadVariable())
global.Longshot=real(LoadVariable())
global.Noisemaker=real(LoadVariable())
global.Hushcracker=real(LoadVariable())

//Training
global.EnforcersTrained=real(LoadVariable())
global.ProsTrained=real(LoadVariable())

file_text_close(ProgressFile)

GoToRoom(MissionInterface)
