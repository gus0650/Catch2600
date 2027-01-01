# Notes

- **Title screen:** drawn with the batari Basic playfield (32 x 11 blocks). "CANDY" and "CATCH" fill all 11 rows, so "2600" is left out.
- **Start and reset:** the paddle button starts the game (`joy0right` is the button of paddle 0). RESET sets the score to 0 and returns to the title screen.
- **Missed candy (since V1.4):** a low buzz plays, no more candies fall, the bucket still moves. The paddle button returns to the title screen. The score is cleared when the next game starts.
- **Score on the title screen (since V1.5):** hidden by giving it the background color (`scorecolor`).
- **Longer sounds (since V1.5):** the start tone and the buzz use one timer (`beep`) with `beeptype` and `beeppitch`.
- **Button release:** the button must be released once before it counts (`released`), so one press never skips a screen.
- **Candies (since V1.6):** the falling object is `player1` (8 x 6 pixels) instead of the ball, which can only be a plain rectangle. The color changes with every candy: red, yellow, turquoise, pink (`candycolors`).
- **Slanted fall (since V1.7):** starts at 10 points and stays on until the next game (`slant`). The direction is random for every candy. One step sideways for every 2 steps down, so the angle is the same at both speeds. At the edges (x = 2 and 152) the direction flips.
- **Start position (since V1.8):** a random number from 0 to 152, rolled again if it is higher, so every position is equally likely. Before, all higher numbers became 80, so 40 % of the candies started there. This needs the 16 bit random generator (`rand16`): with the standard one, rolling again gets stuck in a short loop and never reaches the right side.
- **Hiding objects:** on the title screen the bucket and the candy are moved off screen (y = 200). The ball is not used and stays there.
- **ROM size:** 4 KB, 2,283 bytes still free in V1.8.
- **Browser version:** uses only the core of Javatari.js 5.0.4 (CPU, RIOT, TIA, bus, 4K cartridge), unmodified. Picture, sound and controls are in `code/web/player.js` and `code/web/index.html`.
- **Paddle range in the browser:** the slider covers paddle values 212 (left) to 46 (right). Below about 44 the bucket leaves the right edge and the picture breaks up.
- **Itch.io:** uploaded with butler to `gus0650/catch2600:atari2600`.
- **ROM file name:** `candycatch.a26` in the repository. For Itch.io it is copied to `candycatch-v<version>.a26`, with the version taken from the `rem V...` line in `catch.bas`.
