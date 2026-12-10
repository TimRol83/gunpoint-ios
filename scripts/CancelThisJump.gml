
        JumpCancel=true
        if Contact="Down" {
            PreserveBottom()
            sprite_index=sPlayer
            RestoreBottom()
        } else if Contact="Up" { //Think the rest of these are unnecessary
            PreserveTop()
            sprite_index=sPlayerHang
            RestoreTop()
        } else if Contact="Left" {
            PreserveLeft()
            sprite_index=sPlayerClimb
            RestoreLeft()
        } else if Contact="Right" {
            PreserveRight()
            sprite_index=sPlayerClimb
            RestoreRight()
        } 
        MouseControls=true
        KeyControls=true
