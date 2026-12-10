oPlayer.ScriptFilename=argument0
oInventory.NextMission=argument1
with (oTextMessage) { instance_destroy(); }
instance_create(480,270,oTextMessage)
oTextMessage.ClientPortrait=argument2
oTextMessage.ClientName=argument3
oTextMessage.ClientBio=argument4
sound_play(aVibrate)
sound_volume(aVibrate,1)
KeyControls=false
MouseControls=false
