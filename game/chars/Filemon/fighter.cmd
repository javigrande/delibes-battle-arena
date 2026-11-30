[Defaults]
command.time = 15
command.buffer.time = 3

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

[Command]
name = "qcf_a"
command = ~D, DF, F, a
time = 20

[Statedef -1]

[State -1, Special]
type = ChangeState
value = 300
trigger1 = AILevel = 0 && Ctrl && StateType = S && Power >= 500 && (Command = "special" || Command = "qcf_a")
trigger2 = AILevel > 0 && Ctrl && StateType = S && Power >= 500 && P2BodyDist X < 85 && Random < 35

[State -1, Combo finisher]
type = ChangeState
value = 210
trigger1 = AILevel = 0 && StateNo = 201 && MoveHit && Time >= 5 && Command = "b"
trigger2 = AILevel = 0 && StateNo = 201 && MoveHit && Time >= 5 && Command = "y"

[State -1, Combo second jab]
type = ChangeState
value = 201
trigger1 = AILevel = 0 && StateNo = 200 && MoveHit && Time >= 5 && Command = "a"

[State -1, Air dive]
type = ChangeState
value = 280
trigger1 = AILevel = 0 && StateType = A && Ctrl && Var(20) = 0 && Command = "x"

[State -1, Air kick]
type = ChangeState
value = 270
trigger1 = AILevel = 0 && StateType = A && Ctrl && Var(20) = 0 && Command = "c"
trigger2 = AILevel = 0 && StateType = A && Ctrl && Var(20) = 0 && Command = "z"

[State -1, Air punch]
type = ChangeState
value = 260
trigger1 = AILevel = 0 && StateType = A && Ctrl && Var(20) = 0 && Command = "a"
trigger2 = AILevel = 0 && StateType = A && Ctrl && Var(20) = 0 && Command = "b"
trigger3 = AILevel = 0 && StateType = A && Ctrl && Var(20) = 0 && Command = "y"

[State -1, Sweep]
type = ChangeState
value = 250
trigger1 = AILevel = 0 && Ctrl && StateType != A && Command = "holddown" && Command = "c"
trigger2 = AILevel = 0 && Ctrl && StateType != A && Command = "holddown" && Command = "z"
trigger3 = AILevel = 0 && Ctrl && StateType != A && Command = "holddown" && Command = "x"

[State -1, Low punch]
type = ChangeState
value = 240
trigger1 = AILevel = 0 && Ctrl && StateType != A && Command = "holddown" && Command = "a"
trigger2 = AILevel = 0 && Ctrl && StateType != A && Command = "holddown" && Command = "b"
trigger3 = AILevel = 0 && Ctrl && StateType != A && Command = "holddown" && Command = "y"

[State -1, High kick]
type = ChangeState
value = 230
trigger1 = AILevel = 0 && Ctrl && StateType = S && Command = "x"

[State -1, Medium kick]
type = ChangeState
value = 220
trigger1 = AILevel = 0 && Ctrl && StateType = S && Command = "c"
trigger2 = AILevel = 0 && Ctrl && StateType = S && Command = "z"

[State -1, Heavy punch]
type = ChangeState
value = 210
trigger1 = AILevel = 0 && Ctrl && StateType = S && Command = "b"
trigger2 = AILevel = 0 && Ctrl && StateType = S && Command = "y"

[State -1, Jab]
type = ChangeState
value = 200
trigger1 = AILevel = 0 && Ctrl && StateType = S && Command = "a"

[State -1, CPU attack 200]
type = ChangeState
value = 200
trigger1 = AILevel > 0 && Ctrl && StateType = S && P2BodyDist X < 52 && Random < 22

[State -1, CPU attack 210]
type = ChangeState
value = 210
trigger1 = AILevel > 0 && Ctrl && StateType = S && P2BodyDist X < 52 && Random < 22

[State -1, CPU attack 220]
type = ChangeState
value = 220
trigger1 = AILevel > 0 && Ctrl && StateType = S && P2BodyDist X < 52 && Random < 22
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
