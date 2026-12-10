if instance_exists(LinkTarget) { 
    global.ActivatorX=x
    LinkTarget.Activate=true
    if LinkTarget=global.UndoSource or LinkTarget=global.UndoTarget {
        ResetUndo()
    }
}

if self.id=global.UndoSource or self.id=global.UndoTarget{
    ResetUndo()
}
