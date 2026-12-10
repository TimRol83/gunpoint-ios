if argument1="Left" { PreserveLeft() } else { PreserveRight() }
if argument2="Top" { PreserveTop() } else { PreserveBottom() }
sprite_index=argument0
if argument1="Left" { RestoreLeft() } else { RestoreRight() }
if argument2="Top" { RestoreTop() } else { RestoreBottom() }
