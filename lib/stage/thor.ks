@lazyglobal off.

global thor is lex(
    "launch", launch@
).

local function launch {
    parameter hdg, target_alt, target_pitch is 6, target_vel is 150.

    lock throttle to 1.0.

    local engine is ship:partsdubbed("ROE-LR79")[0].
    local boosters is ship:partsdubbed("ROE-Castor1").
    stage.
    wait until stage:ready.
    wait until engine:thrust > (engine:maxthrust * 0.9).
    stage.

    if boosters:length > 0 {
        when boosters[0]:thrust < 1 then {
            print "Dropping boosters".
            stage.
        }
    }


    lock steering to heading(hdg, 90 - min(target_pitch, target_pitch * (ship:velocity:surface:mag / target_vel)), -hdg).
    wait until ship:velocity:surface:mag > target_vel.
//    wait until steering_locked().
    print "Heading stable, switching to gravity turn".
    set warp to 3.

    lock steering to lookdirup(ship:srfprograde:forevector, ship:up:forevector).

    wait until ship:altitude > 100000.
    if not ship:partsdubbed("SSTUHollowRing"):empty {
        set warp to 0.
        wait until kuniverse:timewarp:issettled.
        print "Dropping Fairings".
        stage.
        wait 2.
        set warp to 3.
    }


//    print "Switching to target AP mode".
//    local pitch_pid is pidloop(0.0003, 0, 0, -90, 90, 1).
//    set pitch_pid:setpoint to target_alt.
//    local wanted_hdg is ship:srfprograde.
//    lock steering to wanted_hdg.
//
//    until ship:thrust = 0 {
//        local wanted_pitch is pitch_pid:update(time:seconds, ship:obt:apoapsis).
//        local neutral_pitch is ship:obt:trueanomaly / 2 - 90.
//        set wanted_hdg to heading(hdg, wanted_pitch, -hdg).
//    }

    wait until ship:thrust = 0.
    unlock steering.
    lock throttle to 0.0.
    set warp to 0.
    wait until kuniverse:timewarp:issettled.
}
