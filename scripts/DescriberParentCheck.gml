DescriberClock=DescriberClock+1
if !instance_exists(Parent) { instance_destroy() }
if DescriberClock>1 {
    DescriberClock=0
}
