# 🦕 SoloMate

A travel-buddy app for solo travellers, designed **women-first**.
Find someone heading to the same place at the same time, and meet them on your own terms.

**Live demo:** [your Netlify link]
**Platform:** iOS (Flutter) and web

[Screenshot: Discover | Buddy | Chat | Profile]

---

## The problem

Travelling alone is great, but sometimes you want company for one thing:
a hike, a dinner, splitting a car. Most "travel buddy" apps work like dating apps,
and women often pay for being visible with unwanted messages.

**Who it is for:** solo travellers, especially women, who want short, safe,
trip-based company — not dating.

## What makes it different

- **Women-only visibility.** A woman can choose to be visible only to other women.
  The rule is symmetric: she is hidden from everyone else, and she only sees women.
- **Safe by default.** New women start as *Women only*. Becoming more visible
  asks for confirmation; becoming safer never does.
- **Shells instead of likes.** You don't "like" a person. You send a shell with a
  structured opener about their trip, so the first message is about travelling together.
- **No free-text first message.** You pick one of three trip-based openers.
  This reduces harassment.
- **Progressive trust.** You only see someone's full profile and can chat
  after they accept your shell.
- **Trust signals.** Verified trips for everyone, and men's profiles show how many
  women have vouched for them.

## Features

| Area | What it does |
| --- | --- |
| Sign in | Email/password and Google sign-in |
| Onboarding | Name, age (18+), gender, next trip |
| Discover | Swipe cards with drag, animation and SHELL / NEXT stamps |
| Shells | Bottom sheet with three openers and a live preview |
| Buddy | Inbox of received shells: *Say hi* or *Not now*, with a badge count |
| Messages & chat | Real-time chat between accepted buddies |
| Profile | Your trip, dino avatar and *Who can see me* setting |

## Safety and security

Safety rules are enforced in **two layers**:

1. **App logic** (`lib/logic/visibility.dart`) — pure functions, covered by unit tests.
2. **Database (Supabase Row Level Security)** — the same rules run inside Postgres,
   so they cannot be bypassed by calling the API directly.

Examples of what the database enforces:

- You only receive profiles you are allowed to see.
- You can only send a shell to someone you can see.
- Only the two members of an **accepted** shell can read or send chat messages.
- Messages are text only, 1–500 characters.
- Age must be 18+, and gender cannot be changed after onboarding.
- If you have no profile yet, you see nothing (*fail closed*).

**About the API key:** the Supabase anon key is included in the app on purpose.
It only identifies the project. What protects the data is Row Level Security.
The `service_role` key is never used in the app.

## Tech stack and why

| Choice | Why |
| --- | --- |
| **Flutter + Dart** | One codebase for iOS and web. My "one new thing" for this project. |
| **Supabase** | Postgres, auth, Row Level Security and realtime in one place. |
| **Repository pattern** | Screens never talk to the database directly, so the data source can change without touching the UI. |
| **flutter_test** | Unit tests for safety rules and openers, widget test for the profile card. |

## Project structure

```
lib/
├─ main.dart        App entry, theme, auth gate
├─ models/          Data shapes (Profile, shells, messages)
├─ logic/           Pure rules: visibility, shells, date format (unit tested)
├─ data/            Repositories: the only place that talks to Supabase
├─ widgets/         Reusable UI: profile card, swipe deck, shell sheet, avatar
└─ screens/         Full pages: login, onboarding, home, buddy, chat, profile
supabase/
├─ schema.sql       Tables, RLS policies, functions, triggers
└─ seed.sql         Demo travellers (development only)
```

## Scope

| Priority | Items |
| --- | --- |
| **Must** | Swipe cards, women-only visibility, navigation, live link |
| **Should** | Login, database with RLS, shells, buddy inbox |
| **Could** | Real-time chat, Google sign-in, dino avatars *(done)* |
| **Won't (this time)** | Photo upload, push notifications, App Store release |

## Getting started

Requirements: Flutter SDK, Xcode (for iOS), a Supabase project.

1. Create a Supabase project and run `supabase/schema.sql` in the SQL Editor.
   For demo data, also run `supabase/seed.sql`.
2. Copy `env.example.json` to `env.json` and add your project URL and anon key.
3. Run the app:

```bash
flutter pub get
flutter run --dart-define-from-file=env.json
```

Run the tests:

```bash
flutter test
```

Build for web:

```bash
flutter build web --release --dart-define-from-file=env.json
```

## Before production

This is a student project. A real release would also need:

- Separate **development** and **production** Supabase projects (EU region)
- **Email confirmation** turned back on
- **Report and block** users
- **Delete account** inside the app (required by Apple)
- **Sign in with Apple** next to Google sign-in (App Store requirement)
- A **privacy policy** and GDPR data export/deletion
- Google sign-in moved out of *Testing* mode
- Internal testing through **TestFlight** before App Store release

## Next steps

- Custom illustrated dino avatars (designed in Figma)
- Limit to one shell per person
- "Sent" tab in Buddy
- Native Google sign-in (no browser redirect)
- Photo upload and push notifications

## Author

Brianna — UI designer learning frontend development at FutureGames.
## Development log
See [docs/DEVLOG.md](docs/DEVLOG.md) for problems I hit and decisions I made.