 rem CATCH2600
 rem V1.3
 rem written in Batari BASIC
 rem by Gustaf Stechmann
 rem in 2025
 
 set kernel_options no_blank_lines readpaddle
 
 player0:
  %1111111
  %1111111
  %1111111
end

 rem --- title screen: paddle button starts the game, reset returns here ---
titlestart
 COLUPF=255
 COLUBK=02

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
 if !joy0right then goto title

 pfclear
 bally=0

 player0y=80

 ballx = 50

main
 COLUP0=$9a
 COLUPF=255
 COLUBK=02
 
 AUDV0=0

 currentpaddle=0

 player0x=paddle*2

 bally = bally+2
 if switchleftb then bally = bally-1

 if switchrightb then NUSIZ0 = $15

 if collision(player0, ball) then score = score +1: bally=0: ballx=rand: AUDC0=1: AUDV0=15

 if bally > 80 then bally=0: ballx=rand: AUDC0=15: AUDV0=15

 if ballx > 160 then ballx=80

 if switchreset then goto titlestart

 drawscreen

 goto main

