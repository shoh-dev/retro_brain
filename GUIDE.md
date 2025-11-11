## 🧠 `GUIDE.md` — Full Development Guide for **RetroBrain**

### 📘 Overview

**RetroBrain** is a _retro-styled cognitive training app_ with short, engaging mini-games designed to test and improve memory, focus, and reaction speed.
Each game is bite-sized, playable in under 2 minutes, and automatically tracks the user’s progress.

The project is built in **Flutter** and backed by **Supabase** for authentication, storage, and user analytics.

---

## 🚀 Core Goals

1. **Help users sharpen their brain** using fun, nostalgic mini-games.
2. **Measure improvement** over time with stats and streaks.
3. **Deliver instant fun** — simple onboarding, quick play, dopamine-first UX.
4. **Scalable foundation** — easy to add new games without touching core logic.

---

## 🧩 1. Tech Stack

| Layer                  | Technology                   | Purpose                                         |
| ---------------------- | ---------------------------- | ----------------------------------------------- |
| **Frontend**           | Flutter (Dart)               | Cross-platform UI and game rendering            |
| **Backend**            | Supabase                     | Auth, Database, Storage, API                    |
| **State Management**   | Provider or Riverpod (later) | Reactive UI binding                             |
| **Data Sync**          | Supabase Realtime / REST     | Sync user stats, sessions                       |
| **CI/CD (optional)**   | Codemagic or GitHub Actions  | Automated builds & deployments                  |
| **AI Design**          | Google Stitch                | Generates UI mockups based on screen prompts    |
| **AI Logic Assistant** | GPT / Claude                 | Helps generate new games and game logic modules |

---

## 🧱 2. Folder Structure (Recommended)

```
lib/
│
├── core/
│   ├── game_framework/       # Core game engine files
│   ├── services/             # Supabase, analytics, etc.
│   ├── models/               # Data models (Game, Profile, Session)
│   ├── utils/                # Helpers, extensions, formatters
│
├── features/
│   ├── auth/                 # Login, signup, onboarding
│   ├── dashboard/            # Main menu & progress
│   ├── training/             # Daily brain training flow
│   ├── games/                # Individual game implementations
│   │   ├── memory_matrix/
│   │   ├── number_trail/
│   │   ├── focus_flip/
│   │   ├── word_recall/
│
├── widgets/                  # Reusable UI components
├── main.dart                 # App entry
└── routes.dart               # App navigation map
```

---

## 🧠 3. Core Architecture

### 🎮 Game Engine

Each game inherits from a base class (`GameBase`) defined in `game_framework.dart`.
It must implement:

- `onStart()`, `onPause()`, `onResume()`, `onEnd()`
- `buildGame(BuildContext context, GameState state)`

Lifecycle & scoring are managed by:

- `GameController`
- `GameState`

📁 Files:

- `lib/core/game_framework/game_base.dart`
- `lib/core/game_framework/game_controller.dart`
- `lib/core/game_framework/game_state.dart`

---

### 🧩 Game Logic (MVP Games)

| Game              | Category  | Description                                          | Core Mechanic     |
| ----------------- | --------- | ---------------------------------------------------- | ----------------- |
| **Memory Matrix** | Memory    | Tap and recall positions of flashing tiles           | Sequence memory   |
| **Number Trail**  | Logic     | Tap numbers from 1 to N in correct order             | Visual scanning   |
| **Focus Flip**    | Attention | Tap correct color shown in text, ignore word meaning | Stroop effect     |
| **Word Recall**   | Verbal    | Memorize words, then recall from list                | Short-term recall |

Each game:

- Implements the `GameBase` contract.
- Has its own `state`, `controller`, and `widgets`.
- Saves game session data to Supabase.

---

## 🧰 4. Database Design (Supabase)

### Tables Summary

| Table           | Description                             |
| --------------- | --------------------------------------- |
| `users`         | Auth-managed users                      |
| `profiles`      | Player metadata and stats               |
| `games`         | Game definitions (metadata and configs) |
| `game_sessions` | Each play instance per user             |
| `scores`        | Session-based score metrics             |

---

### SQL Schema

```sql
-- PROFILES
create table profiles (
  id uuid references auth.users(id) primary key,
  display_name text,
  total_games_played int default 0,
  total_score int default 0,
  level int default 1,
  streak_days int default 0,
  created_at timestamp default now()
);

-- GAMES
create table games (
  id uuid primary key default gen_random_uuid(),
  slug text unique not null,
  title text not null,
  description text,
  type text not null,
  config jsonb,
  icon_url text,
  is_active boolean default true,
  created_at timestamp default now()
);

-- GAME SESSIONS
create table game_sessions (
  id uuid primary key default gen_random_uuid(),
  user_id uuid references auth.users(id) on delete cascade,
  game_id uuid references games(id) on delete cascade,
  started_at timestamp default now(),
  ended_at timestamp,
  duration_seconds int,
  score int,
  level int,
  completed boolean default false
);

-- SCORES
create table scores (
  id uuid primary key default gen_random_uuid(),
  session_id uuid references game_sessions(id),
  metric text,
  value numeric
);
```

---

## 🧑‍💻 5. Development Flow

### Step 1 — Setup

```bash
flutter create retro_brain
cd retro_brain
dart pub add supabase_flutter provider
```

Then initialize Supabase client:

```dart
final supabase = Supabase.instance.client;
```

### Step 2 — Authentication

- Implement Supabase email-based auth.
- Store display name in `profiles`.

### Step 3 — Game Framework

- Add `lib/core/game_framework/` files.
- Implement one test game (Memory Matrix).

### Step 4 — UI Layout

Use **Google Stitch prompts** to design:

- Dashboard (daily games, progress)
- Each mini-game UI
- Result summary screen

### Step 5 — Game State Saving

- On `onEnd()`, call Supabase to insert a new `game_sessions` record.
- Update user’s `total_score` and `streak_days`.

---

## 🧩 6. UI/UX Guidelines

### 🎨 Design Language

- Retro-inspired: pixel fonts, soft neon colors.
- Focused typography (big numbers, short words).
- Rewarding animations (score pop, sound FX).
- Low cognitive load — minimal distractions.

### 🧭 Navigation Flow

1. Splash → Auth → Dashboard
2. Dashboard → Game Select → Game Screen
3. Game Screen → Result → Dashboard

### 🎯 UX Goals

- Session < 2 minutes
- Clear success/failure feedback
- Progress visible on every screen
- Easy “Play Again” button

---

## 🧠 7. Scoring & Progression System

| Metric             | Description                                 |
| ------------------ | ------------------------------------------- |
| `score`            | Points earned per session                   |
| `duration_seconds` | Time spent                                  |
| `level`            | Scales automatically after every 5 sessions |
| `streak_days`      | Daily streak counter                        |
| `accuracy`         | Optional per-game metric                    |

### Progression Formula (example)

```text
level = floor(total_score / 500)
```

---

## 🌐 8. Supabase Integration (Flutter)

Add this in `lib/core/services/supabase_service.dart`:

```dart
import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseService {
  static final SupabaseService _instance = SupabaseService._internal();
  factory SupabaseService() => _instance;
  SupabaseService._internal();

  final client = Supabase.instance.client;

  Future<void> saveGameSession({
    required String userId,
    required String gameId,
    required int score,
    required int duration,
  }) async {
    await client.from('game_sessions').insert({
      'user_id': userId,
      'game_id': gameId,
      'score': score,
      'duration_seconds': duration,
      'completed': true,
      'ended_at': DateTime.now().toIso8601String(),
    });
  }
}
```

---

## 🧠 9. Future Roadmap (Post-MVP)

| Feature                  | Description                                        |
| ------------------------ | -------------------------------------------------- |
| **Adaptive Difficulty**  | AI adjusts difficulty based on past performance    |
| **Global Leaderboards**  | Country, friend, and global rankings               |
| **AI Progress Reports**  | “You improved your visual memory by 12% this week” |
| **Social Mode**          | Compete asynchronously with friends                |
| **Custom Challenges**    | Let users create and share mini-games              |
| **Premium Subscription** | Access advanced analytics and exclusive games      |

---

## 💰 10. Monetization Strategy

1. **Free tier** → Daily 3 games limit
2. **Pro tier ($4.99/month)** → Unlimited plays + stats
3. **Lifetime unlock ($19.99)** → One-time access to all games
4. **Referral Rewards** → “Invite 3 friends → unlock Pro for a week”

---

## 🪄 11. Marketing Strategy

| Channel                      | Action                                                         |
| ---------------------------- | -------------------------------------------------------------- |
| **App Store Optimization**   | “Brain games,” “memory trainer,” “retro focus app” keywords    |
| **TikTok / Instagram Reels** | Showcase short gameplay clips (nostalgic tone)                 |
| **Indie App Launches**       | Post on Product Hunt, IndieHackers, and Reddit (r/SideProject) |
| **Gamified Challenges**      | “7-Day Brain Focus Challenge” series                           |
| **Email Funnel**             | Weekly insights + game tips                                    |

---

## 🧩 12. Development Priorities (Solo Developer Focus)

1. ✅ Setup Supabase schema and Flutter project
2. ✅ Implement `game_framework.dart`
3. ✅ Build **Memory Matrix** game (single playable game)
4. ✅ Add Supabase integration for scores
5. ✅ Build simple dashboard UI
6. 🚀 Publish closed beta (TestFlight / Google Play Beta)
7. 📈 Add analytics and share feedback loop

---

## 🧾 13. Summary

**RetroBrain** MVP focuses on:

- Four mini-games powered by one shared engine.
- Simple Supabase backend.
- Nostalgic retro UI.
- Lightweight yet expandable structure.

Once the MVP is stable:

- Add leaderboard and adaptive difficulty.
- Introduce Pro subscription.
- Scale to web or desktop versions later.
