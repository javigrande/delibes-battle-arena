[Defaults]
command.time = 15
command.buffer.time = 1

[Command]
name = "x"
command = x
time = 12

[Command]
name = "y"
command = y
time = 12

[Command]
name = "z"
command = z
time = 12

[Command]
name = "a"
command = a
time = 12

[Command]
name = "b"
command = b
time = 12

[Command]
name = "c"
command = c
time = 12

[Command]
name = "start"
command = s
time = 12

[Command]
name = "holdfwd"
command = /F
time = 12

[Command]
name = "holdback"
command = /B
time = 12

[Command]
name = "holdup"
command = /U
time = 12

[Command]
name = "holddown"
command = /D
time = 12

[Command]
name = "FF"
command = F,F
time = 12

[Command]
name = "BB"
command = B,B
time = 12

[Command]
name = "special"
command = x+y
time = 12

[Statedef -1]

[State -1, Attack special]
type = ChangeState
value = 300
triggerall = Ctrl && StateType = S
triggerall = Power >= 500
trigger1 = AILevel = 0 && Command = "special"
trigger2 = AILevel > 0 && P2BodyDist X < 85 && Random < 35

[State -1, Attack z]
type = ChangeState
value = 220
triggerall = Ctrl && StateType = S
trigger1 = AILevel = 0 && Command = "z"
trigger2 = AILevel > 0 && P2BodyDist X < 52 && Random < 22

[State -1, Attack y]
type = ChangeState
value = 210
triggerall = Ctrl && StateType = S
trigger1 = AILevel = 0 && Command = "y"
trigger2 = AILevel > 0 && P2BodyDist X < 52 && Random < 22

[State -1, Attack x]
type = ChangeState
value = 200
triggerall = Ctrl && StateType = S
trigger1 = AILevel = 0 && Command = "x"
trigger2 = AILevel > 0 && P2BodyDist X < 52 && Random < 22

[State -1, Attack a]
type = ChangeState
value = 200
triggerall = Ctrl && StateType = S
trigger1 = AILevel = 0 && Command = "a"

[State -1, Attack b]
type = ChangeState
value = 210
triggerall = Ctrl && StateType = S
trigger1 = AILevel = 0 && Command = "b"

[State -1, Attack c]
type = ChangeState
value = 220
triggerall = Ctrl && StateType = S
trigger1 = AILevel = 0 && Command = "c"

[State -1, Manual run]
type = ChangeState
value = 100
trigger1 = AILevel = 0 && Ctrl && StateType = S && Command = "FF"
[State -1, CPU advance]
type = ChangeState
value = 20
triggerall = AILevel > 0 && Ctrl && StateType = S
trigger1 = P2BodyDist X > 35 && StateNo != 20
[State -1, CPU speed]
type = VelSet
trigger1 = AILevel > 0 && Ctrl && StateType = S && P2BodyDist X > 35
x = 3
