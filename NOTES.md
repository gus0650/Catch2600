# Notes

- **Title screen:** drawn with the batari Basic playfield (32 x 11 blocks). "CANDY" and "CATCH" fill all 11 rows, so "2600" is left out.
- **Start and reset:** the paddle button starts the game (`joy0right` is the button of paddle 0). RESET sets the score to 0 and returns to the title screen.
- **Missed ball (since V1.4):** a low buzz plays, no more balls fall, the bat still moves. The paddle button returns to the title screen. The score is cleared when the next game starts.
- **Score on the title screen (since V1.5):** hidden by giving it the background color (`scorecolor`).
- **Longer sounds (since V1.5):** the start tone and the buzz use one timer (`beep`) with `beeptype` and `beeppitch`.
- **Button release:** the button must be released once before it counts (`released`), so one press never skips a screen.
- **Hiding objects:** on the title screen the paddle and the ball are moved off screen (y = 200).
- **ROM size:** 4 KB, 2,453 bytes still free in V1.5.
- **Browser version:** uses only the core of Javatari.js 5.0.4 (CPU, RIOT, TIA, bus, 4K cartridge), unmodified. Picture, sound and controls are in `web/player.js` and `web/index.html`.
- **Paddle range in the browser:** the slider covers paddle values 212 (left) to 46 (right). Below about 44 the paddle leaves the right edge and the picture breaks up.
- **Itch.io:** uploaded with butler to `gus0650/catch2600:atari2600`.
