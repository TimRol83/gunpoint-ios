if global.SkipsLeft>0 {
    global.SkipsLeft=global.SkipsLeft-1
    oInventory.NextRoom=global.NextRoom
    oInventory.Skipped=true //disalbes certain achievements
    CompleteLevel()
}
