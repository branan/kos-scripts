@lazyglobal off.
wait until ship:unpacked.
rcs off.

runoncepath("0:/lib/common.ks").
runoncepath("0:/lib/stage/thor.ks").
runoncepath("0:/lib/stage/able.ks").

local hdg is 90.

thor:launch(hdg, 250_000, 7).
stage.
able:orbit(hdg, true).
stage.
