# Wandlight

A Harry Potter trivia climb. Two towers and twenty floors. In the first tower, each floor asks twenty questions, and one wrong answer restarts the floor you are on. You never lose a floor you have already lit.

**Play:** https://erng.github.io/wandlight/

## The second tower

Lighting all ten floors opens a second tower, floors 11 to 20, where every floor is a different game: true or false, emoji riddles, odd one out, who am I, spell duel, what came first, muddled letters, the potion lab, a lightning round and a final duel. Each floor draws 10 of its 30 questions, and one wrong answer restarts that floor, as in the first tower. Its questions are in `const GAMES` in `index.html`, and in `games` in `thai.js`.

## How it works (first tower)

- Pass a floor with 20 out of 20 to light its window and unlock the next one.
- Questions get harder as you climb. Each floor has 50, and every attempt draws 20 of them at random.
- Players enter a name and dress up a silly avatar, which shows on the tower and the leaderboard.
- Progress is saved in their own browser. **Save my place** on the tower gives a private link that carries it to another browser or phone.
- Music and sound effects have separate on/off buttons.
- To change the song, replace `music.mp3` with another file of the same name.

## The shared leaderboard

Names, avatars and floors are kept in a free Supabase project called `wandlight` (Singapore). The game uses its public, publishable key. Never put the secret key in this repository.

To move it to another Supabase project, run `leaderboard.sql` once in that project's SQL Editor, then change `LEADERBOARD_URL` and `LEADERBOARD_KEY` in `index.html`.

Free projects pause after about a week with no activity. If the board stops loading, open the Supabase dashboard and restore the project.

To remove a player, delete their row from `wandlight_players` in the Table Editor. Scores come from the player's browser, so a determined cheat could fake one.

## Editing questions

The questions are in `index.html`. Search for `const FLOORS`. Each question is one line:

```
["Question?", "Correct answer", "Wrong", "Wrong", "Wrong", "Note shown afterwards", "3.8"],
```

The last part says where to find the answer: "3.8" means book 3, chapter 8. The Thai version uses the same one. The game shuffles the answers. Each floor can hold any number of questions from 20 up. Keep the commas and quotation marks as they are.

## Thai

The game is in English and Thai, with a switch at the top of the first screen and the tower. Phones set to Thai start in Thai. All the Thai text is in `thai.js`, with questions in the same order and format as the English ones. The two lists are separate, so add or fix a question in both.

## Credits

An unofficial fan game based on the books, not affiliated with J.K. Rowling, her publishers or Warner Bros. The artwork and sound effects are original. The background music is "Snowfall and Spells". The fonts are Mystery Quest, Almendra, Alegreya Sans, Charm and Mali, used under the SIL Open Font License.
