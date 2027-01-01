CATCH2600

a very simple game
for the Atari 2600
written in Batari BASIC
by Gustaf Stechmann
in 2025.

This is a very simple game where you must control a bucket left/right using the paddle controller, and catch candies falling from the sky.

Think of it as a very much simplified version of "Breakout" or "Kaboom!".

I wrote this game for my kids who are very little, as a training excercise to get accustomed to the paddle controller.

Press the paddle button on the title screen to start.

From 10 points on, the candies fall at a slight angle and bounce off the edges of the screen.

If you miss a candy, the game is over. You can still move the bucket. Press the paddle button to return to the title screen.

Press RESET at any time to return to the title screen.

Set left difficulty switch to A to increase the speed of the candies.

Set right difficulty switch to A to halve the size of the bucket.

Enjoy!

## What is in this repository

- `code/src/catch.bas` - the game source (batari Basic)
- `code/bin/candycatch.a26` - the finished 4 KB ROM
- `code/web/` - browser version with paddle emulation
- `code/build.sh` - builds the ROM and updates the browser version
- `promo/` - cover artwork (`splashart.png`) and the Itch.io description (`blurb.txt`)
- `screenshots/` - title screen and gameplay. The trails behind candy and bucket were added to show movement, they are not in the game.
- `NOTES.md` - technical notes, `TODO.md` - open points, `MILESTONES.md` - versions and their features

## Building

Get [batari Basic](https://github.com/batari-Basic/batari-Basic) and [dasm](https://github.com/dasm-assembler/dasm), run `make` in both, and copy the `dasm` program into the batari Basic folder. Then:

    bB=/path/to/batari-Basic code/build.sh

## Playing in the browser

Open `code/web/index.html`. Drag the yellow knob, use the mouse, or press the arrow keys to move. The red button, a click, a short tap on the picture or the space bar is the paddle button. R is RESET.

The emulation in `code/web/core.js` comes from [Javatari.js](https://github.com/ppeccin/javatari.js) by Paulo Augusto Peccin and is licensed under the GNU AGPL v3, see `code/web/LICENSE-javatari.txt`.
