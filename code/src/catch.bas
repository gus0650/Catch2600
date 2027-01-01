 rem CATCH2600
 rem V1.8
 rem written in Batari BASIC
 rem by Gustaf Stechmann
 rem in 2025
 
 set kernel_options no_blank_lines readpaddle
 
 dim missed = a
 dim beep = b
 dim released = c
 dim beeptype = d
 dim beeppitch = e
 dim candy = f
 dim slant = g
 dim direction = h
 dim points = score+2

 rem better random numbers (16 bit)
 dim rand16 = i

 player0:
  %1111111
  %1111111
  %1111111
end

 rem the falling candy
 player1:
  %00011000
  %10111101
  %11111111
  %11111111
  %10111101
  %00011000
end

 rem candy colors: red, yellow, turquoise, pink
 data candycolors
 $44, $1C, $B8, $58
end

 rem --- title screen: paddle button starts the game, reset returns here ---
titlestart
 released=0
 AUDF0=0

 COLUPF=255
 COLUBK=02

 rem hide score (same color as background)
 scorecolor=02

 rem hide bucket and candy (the ball is not used)
 player0y=200
 player1y=200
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
 player1y=0
 candy=0
 slant=0
 direction=0
 score=0
 scorecolor=0
 missed=0

 rem start sound
 beep=15: beeptype=4: beeppitch=19

 player0y=80

 player1x = 50

main
 COLUP0=$9a
 COLUP1=candycolors[candy]
 COLUPF=255
 COLUBK=02
 
 AUDV0=0
 AUDF0=0
 if beep>0 then beep=beep-1: AUDC0=beeptype: AUDF0=beeppitch: AUDV0=12

 currentpaddle=0

 player0x=paddle*2

 if switchrightb then NUSIZ0 = $15

 if missed=1 then goto gameover

 player1y = player1y+2
 if switchleftb then player1y = player1y-1

 rem slanted fall: 1 step sideways for every 2 steps down, bounce off the screen edges
 if direction=1 && player1x > 151 then direction=2
 if direction=2 && player1x < 2 then direction=1
 if player1y{0} then goto nosidestep
 if direction=1 then player1x = player1x+1
 if direction=2 then player1x = player1x-1
nosidestep

 if !collision(player0, player1) then goto nocatch
 score = score +1: player1y=0: candy=candy+1: AUDC0=1: AUDV0=15
 if candy > 3 then candy=0

 rem random start position, roll again if it is off screen
newposition
 player1x=rand
 if player1x > 152 then goto newposition

 rem from 10 points on, candies fall at a slant, left or right at random
 if points = $10 then slant=1
 if slant=0 then goto nocatch
 temp1=rand
 direction=(temp1&1)+1
nocatch

 rem candy missed: low buzz, no more candies
 if player1y > 87 then missed=1: beep=24: beeptype=6: beeppitch=7: released=0: player1y=200


nextframe
 if switchreset then goto titlestart

 drawscreen

 goto main

 rem --- candy missed: bucket still moves, paddle button returns to title ---
gameover
 if !joy0right then released=1: goto nextframe
 if released=1 then goto titlestart

 goto nextframe

