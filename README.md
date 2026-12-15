# 🐚 Hippocamp

A travel-buddy app for solo travellers. Women-friendly, open to everyone.

**Live demo:** (https://solomate-bri.netlify.app/)

<p>
  <img src="docs/screenshots/discover.png" width="200">
  <img src="docs/screenshots/buddy.png" width="200">
  <img src="docs/screenshots/chat.png" width="200">
  <img src="docs/screenshots/profile.png" width="200">
</p>


## Why

Sometimes you just want company for a hike or a dinner. Most buddy apps feel like dating apps. Hippocamp is for short, trip-based company — and women decide who sees them.

## Highlights

- Women can hide from men, and still choose to see everyone
- Send a shell (not a like) with a trip-based opener
- Chat only after someone accepts
- Safety rules are enforced in the database, not just the app

## Tech

Flutter (iOS + web) · Supabase (login, database, storage, real-time chat) · tested with flutter_test

## Run it

1. Run `supabase/schema.sql` (and `seed.sql` for demo data) in Supabase
2. Copy `env.example.json` to `env.json` and add your keys
3. `flutter run --dart-define-from-file=env.json`

## More

- [Dev log](docs/DEVLOG.md)
- Before launch: report/block, delete account, Apple sign-in, privacy policy
- Demo photos from Unsplash

Made by Brianna, UI designer learning frontend at FutureGames.