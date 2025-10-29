@lazyglobal off.
wait until ship:unpacked.
rcs off.

runoncepath("0:/lib/common.ks").
runoncepath("0:/lib/stage/thor.ks").
runoncepath("0:/lib/stage/able.ks").

local hdg is 90.

thor:launch(hdg, 250_000, 8).
stage.
able:yeet(hdg, 3_050_000).

rcs off.
able:power_down().
wait 1.
set warpmode to "rails".
set warp to 2.
wait until eta:apoapsis < 120.
set warp to 1.
wait until eta:apoapsis < 45.
set warp to 0.
wait 1.
wait until kuniverse:timewarp:issettled.
able:power_up().
lock steering to ship:prograde.
rcs on.
wait 1.
wait until steering_locked(0.05).
wait until eta:apoapsis < 20.
stage.
