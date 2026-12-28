# Wandlight

A Harry Potter trivia climb. Ten floors, twenty questions each, and one wrong answer restarts the floor you are on. You never lose a floor you have already lit.

**Play:** https://erng.github.io/wandlight/

## How it works

- Pass a floor with 20 out of 20 to light its window and unlock the next one.
- Questions get harder as you climb, and come in a new order every time.
- Players enter a name and dress up a silly avatar, which shows on the tower and the leaderboard.
- Progress is saved in their own browser.
- Music and sound effects have separate on/off buttons.
- To change the song, replace `music.mp3` with another file of the same name.

## Turning on the shared leaderboard

Until you do this, the leaderboard only shows players on the same device.

1. Create a free project at https://supabase.com
2. Open the SQL Editor, paste in everything from `leaderboard.sql` and run it once.
3. Copy the project URL and the **publishable** key from Connect, or Settings > API Keys. Never use the secret key here.
4. In `index.html`, search for `LEADERBOARD_URL` and paste both between the quotation marks:

```
const LEADERBOARD_URL = "https://your-project.supabase.co";
const LEADERBOARD_KEY = "sb_publishable_...";
```

To remove a player, delete their row from `wandlight_players` in the Table Editor. Scores come from the player's browser, so a determined cheat could fake one.

## Editing questions

The questions are in `index.html`. Search for `const FLOORS`. Each question is one line:

```
["Question?", "Correct answer", "Wrong", "Wrong", "Wrong", "Note shown afterwards"],
```

The game shuffles the answers. Keep the commas and quotation marks as they are.

## Credits

An unofficial fan game based on the books, not affiliated with J.K. Rowling, her publishers or Warner Bros. The artwork and sound effects are original. The background music is "Snowfall and Spells". The fonts are Mystery Quest, Almendra and Alegreya Sans, used under the SIL Open Font License.
