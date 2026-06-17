# LingoBreeze — My Vocabulary

A single, polished feature from the LingoBreeze language-learning app: save
vocabulary words you want to learn later, and review them in a clean,
modern list. Built with Flutter (Clean Architecture + Riverpod) and a
Node.js/Express API, backed by Firebase Firestore.

## How the two data sources work together

The brief asks for two things that aren't the same list, so this project
keeps them distinct on purpose:

| Source | Purpose | Used by |
|---|---|---|
| `GET /words` (Node API) | A shared word catalog | Quick-pick suggestion chips inside the **Add Word** sheet — tap a chip to prefill the form, per the brief's "retrieve from the API, then save it" flow |
| Firestore `vocabulary` collection | The user's **personal saved list** | The **My Vocabulary** screen — loading / empty / error / success states all reflect this collection in real time |

Saving a word always writes to Firestore, regardless of whether it came
from a suggestion chip or was typed manually.

## Folder structure

```text
flutter-app/
  lib/
    core/                     # cross-feature building blocks
      constants/               # colors, spacing, copy — single source of truth
      theme/                    # Material 3 ThemeData
      widgets/                  # GlassContainer, PrimaryButton, AppBackground...
      error/                    # Failure + Exception types
      utils/                    # validators
    features/vocabulary/
      domain/                   # entities, repository contract, usecases — pure Dart
      data/                     # models, datasources (REST + Firestore), repository impl
      presentation/             # pages, widgets, Riverpod providers
  test/                        # usecase unit test (sample)
backend/
  src/
    routes/                    # words.routes.js
    controllers/                # words.controller.js
    data/                       # in-memory catalog (swap for a DB later)
    middlewares/                # 404 + centralized error handler
    app.js                     # Express app wiring (testable, no listen())
    server.js                  # bootstraps dotenv + app.listen()
README.md
```

The dependency rule is strict: `domain/` never imports from `data/` or
`presentation/`. `presentation/` only talks to `domain/` (via usecases) and
to Riverpod providers — never directly to Firestore or `http`.

## Design language

- **Palette**: warm coral primary (`#FF6F59`), "breeze" teal accent
  (`#2EC4B6`), golden highlight (`#FFD166`), on a cream background
  (`#FFF8F0`) — a sunrise-meets-air motif fitting the "Breeze" name.
- **Typography**: Sora (display, geometric/friendly) paired with Inter
  (body, highly readable at small sizes), loaded via `google_fonts`.
- **Signature element**: frosted glassmorphism cards (`GlassContainer`)
  used consistently for word cards and the search bar.
- States: shimmer skeleton loading, Lottie-powered empty state with a
  graceful icon fallback, a plain-spoken error state, haptic feedback on
  every primary action, and an animated staggered list entrance.

## Setup

### 1. Backend (Node.js / Express)

```bash
cd backend
cp .env.example .env
npm install
npm run dev        # http://localhost:3000/words
```

`GET /words` returns:

```json
[
  { "id": "1", "word": "Apple", "meaning": "A fruit", "translation": "Manzana" },
  { "id": "2", "word": "Beautiful", "meaning": "Pleasing to look at", "translation": "Hermosa" }
]
```

### 2. Flutter app

This repo ships `lib/`, `pubspec.yaml`, and `test/` only — run `flutter
create .` once to generate the platform folders (`android/`, `ios/`, etc.)
that Git normally excludes for AI-assisted starter projects:

```bash
cd flutter-app
flutter create . --org com.lingobreeze --project-name lingobreeze
flutter pub get
```

**Connect Firebase:**

```bash
dart pub global activate flutterfire_cli
flutterfire configure
```

This overwrites the placeholder `lib/firebase_options.dart` with your real
project config and creates a `vocabulary` collection on first write — no
manual Firestore setup required.

**Point the app at your backend:**
`WordRemoteDataSourceImpl` defaults to `http://10.0.2.2:3000` (the Android
emulator's alias for your machine's `localhost`). Update the `baseUrl` in
`lib/features/vocabulary/data/datasources/word_remote_datasource.dart` if
you're running on iOS Simulator (`http://localhost:3000`) or a physical
device (your machine's LAN IP).

**Run it:**

```bash
flutter run
```

**Run tests:**

```bash
flutter test
```

## Estimated AI Contribution

```text
UI: 65%
Backend: 50%
Architecture: Manual (AI-assisted implementation of a human-specified layer plan)
```

AI tools accelerated boilerplate (widget scaffolding, Express routing,
README drafting) on top of a Clean Architecture structure, color/type
system, and data-flow design specified up front.
