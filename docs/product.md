# Product rules

Agreed with the product owner on 2026-12-23.

## People

- **Users** sign in with Google. There are no passwords.
- **Groups** are joined through an invite link that does not expire. An admin can regenerate it. A friend can also be added directly.
- **Players** are the people of one group. A player is either a member (has an account) or a guest (does not).
- **Guests** persist and accumulate history. A new member can say "that guest is me"; an admin approves, can link directly, and can undo it.
- **Friends** are requested and accepted. They can see each other's profile and be added to groups without a link.

## Permissions

| Action | Who |
| --- | --- |
| Record and edit matches, create guests, add friends | Any member |
| Delete or restore a match | Whoever recorded it, or an admin |
| Remove members, promote admins, rename the group, regenerate the link, resolve claims | Admins |

## Matches

- A match belongs to exactly one group, is recorded once it is over and counts immediately.
- Total score is mandatory; the breakdown is optional and, when present, determines the total.
- Date defaults to today. Colour, starting player, duration and note are optional.
- Every creation, edit, deletion and restoration is kept in a history that all members see and nobody can alter.
- Odd results raise a warning but can be saved.

## Games

Only base games for now, defined by us in `revancha-backend/src/games.ts`.

- **Catan**: 3 to 4 players, one winner, 10 points to win. The winner is suggested from the score and can be changed.
- **Carcassonne**: 2 to 5 players, highest score wins, ties share the victory.

## Ranking and statistics

- One table per game and group, by win percentage, with a minimum of 5 matches to be ranked.
- Profiles show, per game: matches, wins, win percentage, average, best score and streaks. Two users can compare their shared matches.

## Privacy

- Only a group's members see its matches and ranking.
- Friends and people who share a group see a profile's aggregated statistics, never the matches of groups they are not in.
- Emails are never shown.
- Leaving a group keeps the matches and the name. Deleting an account keeps the matches under "deleted player". The only admin must name another before leaving.

## Later

Notifications, photos, Elo, expansions, breakdown statistics, more languages, a `dev` environment and a landing page.
