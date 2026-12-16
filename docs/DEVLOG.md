# Hippocamp — Development log

These are the problems I ran into while building Hippocamp, and how I got past them.

---

## Getting started

- **I couldn't find the iOS Simulator.**
  Turns out the simulator was still downloading in Xcode. I just had to wait.

- **I wrote my fake data, but nothing showed up.**
  I didn't realise that data on its own isn't drawn anywhere. Flutter only shows
  what's inside `build()`, so I had to actually use the data in a widget.
  I also learned to keep `flutter run` open, otherwise hot reload has nothing to update.

- **I changed my code, but the app didn't change.**
  My code had an error, so it didn't compile, and the simulator just kept the old version.
  Now I always check that there are zero errors before I hot reload.

## Dart and layout

- **One mistake gave me a whole list of errors.**
  I had declared `visibleTo` twice. Once I fixed the first error, all the others disappeared.
  Lesson: always start with the first error.

- **My `Visibility` type clashed with Flutter.**
  Flutter already has a widget called `Visibility`. I renamed mine to `ProfileVisibility`.

- **A tag said "City walkKayaking", and there was no error.**
  I forgot a comma. Dart quietly joins two strings that sit next to each other.
  Not every bug shows up as an error.

- **A badge just wouldn't appear.**
  I had typed `SizeBox` instead of `SizedBox`, and `_chip` instead of `_Chip`.
  Dart cares about every letter, including capitals.

- **The app crashed after I added a new function.**
  I had accidentally replaced `initState`, so the data never loaded. I put it back.

## Swipe and animation

- **My "bounce back" animation didn't look like anything.**
  300 ms was too fast for an elastic bounce. I ended up with two different motions:
  a quick fly-out (300 ms) and a slower bounce back (700 ms).
  While you drag, there's no animation at all, so the card sticks to your finger.

- **I had the same "fly out" code in two places.**
  I moved it into one `swipe(direction)` function that both the drag and the buttons use.

## Safety rules

- **The women-only rule had to be right. It's the whole point of the app.**
  So I wrote the tests first, watched them fail, and then wrote the rules (TDD).
  One test checks behaviour, "a man never sees women-only profiles", instead of
  specific names, so it keeps working when the demo data changes.

- **Rules in the app can be skipped by calling the API directly.**
  I added the same rules in the database with Row Level Security, so they can't be bypassed.

- **The database rule kept checking itself forever.**
  It needed my gender from the same table it was protecting.
  I fixed it with a small `security definer` function, `my_profile()`, that only reads my own row.

- **What if a user has no profile?**
  Then they see nobody. If the app doesn't know enough, the answer is "no", not "yes".

- **Someone could change their gender to see women-only profiles.**
  A database trigger now blocks gender changes after onboarding.

## Supabase and login

- **Login failed with `No host specified in URI`.**
  My Supabase URL was empty. The values from `env.json` are added when the app is built,
  so hot restart wasn't enough. I had to quit and run the app again.

- **"Email not confirmed", then a rate limit, then an expired link.**
  I had signed up too many times with email confirmation on.
  I turned confirmation off for development and deleted the stuck users.
  It has to go back on before a real launch.

- **I didn't want my keys on GitHub.**
  They live in `env.json`, which Git ignores. `env.example.json` shows others what to fill in.

- **New users landed in an empty app.**
  They had no profile yet. I added a short onboarding screen that only asks for what
  the app really needs: name, age, gender and next trip.

- **Google gives me a name and an email, but not gender.**
  So Google users still go through onboarding, with their name already filled in.

## Shells and chat

- **Could someone send a shell to a person they're not allowed to see?**
  No. The database only accepts shells to profiles the sender can actually see.

- **Chat should only open after a shell is accepted.**
  A `can_chat` check makes sure the shell is accepted and that I'm one of the two people.

- **New messages didn't appear until I refreshed.**
  I switched from a one-time request to a Supabase realtime stream.

- **The newest message should stay at the bottom.**
  A reversed list (`reverse: true`) did the trick.

- **The Messages tab didn't update after I said hi to someone.**
  I gave it a `ValueKey(version)` and bump the version, so Flutter rebuilds it.

## Performance

- **The app felt laggy.**
  I was testing in debug mode on the simulator, which isn't optimised at all.
  In release mode it's a lot smoother. Lesson: judge performance in release mode.

---

## What I'd do differently

- Plan the database tables before building the screens.
- Test on a real phone in release mode from day one.
- Commit after every small feature.

## Photos

- **My demo photos didn't show up.**
  I pasted the project link with an extra line break in it, so every photo link was broken.
  I fixed the links with one SQL update.

- **A new photo kept showing the old one.**
  The file name stayed the same, so the app used the cached image.
  I add a timestamp to the link (`?v=...`) every time.

- **Swiping left and right fought with scrolling up and down.**
  The swipe deck listened to every direction. I changed it to horizontal only,
  so scrolling a card up and down works.

## Design changes

- **"Women only" also forced women to only see women.**
  That took choice away from them. I split it into two settings:
  who can see me, and who I see.

- **Then a hidden woman's shell never reached the man she sent it to.**
  He couldn't see her, so the shell disappeared. Now sending a shell lets
  that one person see her, and the app tells her before she sends it.

- **Asking for an exact age felt too much.**
  I replaced it with an "I'm 18 or older" checkbox. The database still says no without it.

- **You couldn't tell someone's gender without guessing from photos.**
  I added a small ♀ / ♂ / NB label. Screen readers read the full word.

- **Renamed the app to Hippocamp.**
  SoloMate sounded like dating. I only changed the names people see,
  not the internal ones, so nothing broke the day before handing in.

## Tests

- **A test failed after the card started scrolling.**
  The badge was below the screen and hadn't been built yet.
  The test now scrolls down first, like a real person would.

## What I'm most proud of

Before this, I was a UI designer for mobile apps. I often made two versions of every
design, one for iOS and one for Android. And I argued with developers a lot.
They'd tell me something couldn't be built the way I designed it, and when I got the
app back, it looked crooked compared to my clean design. A couple of years ago, before
AI tools were everywhere, everything was coded by hand, and I honestly couldn't
understand why a precise design turned into something so wobbly.

Looking back, I only saw the screen. My focus was always the visual side, and I
didn't see what was going on behind it.

Building SoloMate changed that. In a design tool, I drag a rectangle and it just
appears. Here, nothing appears until I write it, letter by letter. Every card, every
animation, every safety rule is something I had to understand and type out myself.

The app isn't finished. As a designer, I can see plenty of missing logic and things
I'd still improve. But I'm proud that I'm no longer someone who only looks at the
front of an app. I now understand how it's actually made, from the screen down to
the database, and I can look at a product from more than one angle.
I think that will make me a better designer, and a much better teammate for developers.