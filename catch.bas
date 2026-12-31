 rem CATCH2600
 rem V1.5
 rem written in Batari BASIC
 rem by Gustaf Stechmann
 rem in 2025
 
 set kernel_options no_blank_lines readpaddle
 
 dim missed = a
 dim beep = b
 dim released = c
 dim beeptype = d
 dim beeppitch = e

 player0:
  %1111111
  %1111111
  %1111111
end

 rem --- title screen: paddle button starts the game, reset returns here ---
titlestart
 released=0
 AUDF0=0

 COLUPF=255
 COLUBK=02

 rem hide score (same color as background)
 scorecolor=02

 rem hide paddle and ball
 player0y=200
 bally=200

 playfield:
 ..XXXXX.XXXXX.X...X.XXXX..X...X.
 ..X.....X...X.XX..X.X...X.X...X.
 ..X.....XXXXX.X.X.X.X...X..XXX..
 ..X.....X...X.X..XX.X...X...X...
 ..XXXXX.X...X.X...X.XXXX....X...
 ................................
 ..XXXXX.XXXXX.XXXXX.XXXXX.X...X.
 ..X.....X...X...X...X.....X...X.
 ..X.....XXXXX...X...X.....XXXXX.
 ..X.....X...X...X...X.....X...X.
 ..XXXXX.X...X...X...XXXXX.X...X.
end

title
 currentpaddle=0
 AUDV0=0
 if switchreset then score=0: AUDC0=5: AUDV0=15
 drawscreen
 rem the button must be released once before it counts
 if !joy0right then released=1: goto title
 if released=0 then goto title

 pfclear
 bally=0
 score=0
 scorecolor=0
 missed=0

 rem start sound
 beep=15: beeptype=4: beeppitch=19

 player0y=80

 ballx = 50

main
 COLUP0=$9a
 COLUPF=255
 COLUBK=02
 
 AUDV0=0
 AUDF0=0
 if beep>0 then beep=beep-1: AUDC0=beeptype: AUDF0=beeppitch: AUDV0=12

 currentpaddle=0

 player0x=paddle*2

 if switchrightb then NUSIZ0 = $15

 if missed=1 then goto gameover

 bally = bally+2
 if switchleftb then bally = bally-1

 if collision(player0, ball) then score = score +1: bally=0: ballx=rand: AUDC0=1: AUDV0=15

 rem ball missed: low buzz, no more balls
 if bally > 80 then missed=1: beep=24: beeptype=6: beeppitch=7: released=0: bally=200

 if ballx > 160 then ballx=80

nextframe
 if switchreset then goto titlestart

 drawscreen

 goto main

 rem --- ball missed: bat still moves, paddle button returns to title ---
gameover
 if !joy0right then released=1: goto nextframe
 if released=1 then goto titlestart

 goto nextframe

