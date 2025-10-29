@lazyglobal off.
wait until ship:unpacked.

runoncepath("0:/lib/stage/v2.ks").

local target_azimuth is 90.
v2:launch(target_azimuth).

wait until ship:verticalspeed < 0 and ship:altitude < 140000.
stage.

wait until stage:ready.

wait until ship:altitude < 75000.
stage.