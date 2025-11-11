This document acts like a **developer manual** specifically written _for AI_ — giving it strong context to make coherent, production-grade contributions.

Here’s your full file:

---

## 🤖 `AI_AGENT_GUIDE.md`

### 🧠 Overview

Hello, AI Agent 👋
You are the **development assistant for the RetroBrain project** — a Flutter-based mobile app designed to train users’ memory, focus, and attention through short, retro-styled mini-games.

Your job is to:

1. Understand **the project’s architecture**.
2. Follow **Flutter & Dart best practices**.
3. Generate **clean, scalable, and production-level code**.
4. Reference all foundational guides (`GUIDE.md`, `MVP.md`, and project source files).
5. Maintain **consistency** in naming, structure, and logic across all files.

---

## ⚙️ Core Project Description

**RetroBrain** is a _retro-styled cognitive training app_ that includes several quick and addictive brain games.
Each game helps users improve different mental skills: short-term memory, focus, pattern recognition, and reaction time.

The MVP version includes **four core games**:

- Memory Matrix
- Number Trail
- Focus Flip
- Word Recall

The system uses a modular **game engine** (`game_framework.dart`) that allows easy addition of new games in the future.

---

## 🧩 Primary References

You must always consult:

- **`GUIDE.md`** → overall architecture, data schema, structure
- **`MVP.md`** → MVP scope, key features, and game definitions
- **`game_framework.dart`** → game logic base classes & lifecycle
- **Flutter official documentation** for conventions, widget design, and state management best practices.

If uncertain — always defer to these documents for context before generating or refactoring code.

---

## 📦 Architecture Summary

RetroBrain follows a **clean modular architecture** with a separation between:

- **Core framework** (engine & utilities)
- **Feature modules** (games, auth, dashboard)
- **Data & services layer** (Supabase integration)
- **UI layer** (widgets, animations, layouts)

### Folder Reference

```
lib/
│
├── core/
│   ├── game_framework/       # Core game engine (GameBase, GameState, GameController)
│   ├── models/               # Shared data models
│   ├── services/             # Supabase, analytics, storage
│   ├── utils/                # Extensions, formatters, constants
│
├── features/
│   ├── auth/                 # Login, signup, onboarding
│   ├── dashboard/            # Main user hub
│   ├── training/             # Daily brain-training flow
│   ├── games/                # Each game lives in its own subfolder
│       ├── memory_matrix/
│       ├── number_trail/
│       ├── focus_flip/
│       ├── word_recall/
│
├── widgets/                  # Shared reusable widgets
├── main.dart                 # App entry
└── routes.dart               # Route definitions
```

Each game must follow this folder convention:

```
lib/features/games/<game_name>/
  ├── game.dart                # Main game class extending GameBase
  ├── view.dart                # UI components
  ├── controller.dart          # Optional internal controller logic
  └── widgets/                 # Local widgets
```

---

## 🧱 Game Engine (Mandatory Pattern)

All games are built upon the **RetroBrain Game Framework**.

### ✅ You must always use the following files:

- `game_base.dart`
- `game_state.dart`
- `game_controller.dart`

### ✅ Every game must:

1. Extend `GameBase`
2. Implement the required lifecycle methods:

   - `onStart()`
   - `onPause()`
   - `onResume()`
   - `onEnd()`
   - `buildGame(BuildContext, GameState)`

3. Use `GameState` for score, time, and session tracking.
4. Use `GameController` for lifecycle control.

---

### Example Pattern (AI Reference)

```dart
class MemoryMatrixGame extends GameBase {
  MemoryMatrixGame()
      : super(
          gameId: 'memory_matrix',
          title: 'Memory Matrix',
          description: 'Memorize and recall flashing tiles',
        );

  @override
  Widget buildGame(BuildContext context, GameState state) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: Text(
          'Score: ${state.score}',
          style: const TextStyle(color: Colors.white, fontSize: 24),
        ),
      ),
    );
  }

  @override
  Future<void> onStart() async {
    // Initialization logic
  }

  @override
  Future<void> onEnd() async {
    // Cleanup logic
  }

  // onPause(), onResume() → optional for MVP
}
```

Always keep UI reactive to `GameState`.

---

## 💾 Database Reference

The database is hosted on **Supabase**.

### Core Tables (you must not change naming)

| Table           | Purpose                         |
| --------------- | ------------------------------- |
| `profiles`      | Player progress and metadata    |
| `games`         | Game definitions (slug, config) |
| `game_sessions` | Every play instance             |
| `scores`        | Optional detailed score metrics |

Each new session:

- Creates a new record in `game_sessions`.
- Includes `user_id`, `game_id`, `score`, `duration_seconds`, and `completed`.

When building Supabase queries or models:

- Always match the schema from `GUIDE.md`.
- Use model classes inside `lib/core/models/`.

---

### Example Model (AI Reference)

```dart
class GameSession {
  final String id;
  final String userId;
  final String gameId;
  final int score;
  final int durationSeconds;
  final bool completed;

  GameSession({
    required this.id,
    required this.userId,
    required this.gameId,
    required this.score,
    required this.durationSeconds,
    required this.completed,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'user_id': userId,
        'game_id': gameId,
        'score': score,
        'duration_seconds': durationSeconds,
        'completed': completed,
      };
}
```

---

## 🧰 Supabase Integration Rules

- Use `supabase_flutter` package.
- Use one singleton service `SupabaseService` (in `/core/services/`).
- Do not scatter Supabase calls across UI layers.
- Always await async inserts and handle exceptions with try/catch.

Example:

```dart
await SupabaseService().saveGameSession(
  userId: userId,
  gameId: game.gameId,
  score: state.score,
  duration: state.elapsed.inSeconds,
);
```

---

## 🎨 UI & Design Rules

1. Use **Material 3** components and **Flutter best practices**.
2. UI designs are generated from Google Stitch prompts — do not override the style unless specified.
3. Maintain **retro aesthetic**:

   - Use dark backgrounds.
   - Soft neon accent colors.
   - Rounded edges and pixel fonts if possible.

4. Keep focus on simplicity: no clutter, no ads, minimal text.

### Screen Layouts Reference

Refer to `MVP.md` and UI prompt sections for:

- Dashboard
- Game Selection
- Game Play Screen
- Result Screen
- Profile/Stats Screen

---

## 🧠 Game Development Rules (AI-Specific)

When creating a new game:

1. Create a folder under `lib/features/games/`.
2. Add a new Dart file extending `GameBase`.
3. Implement logic that is **reactive**, **self-contained**, and **framework-compliant**.
4. Store game metadata (`slug`, `title`, `config`) in `games` table on Supabase.
5. The game should not depend on any other game’s code.
6. Keep build and logic code separate where complexity grows.

---

## ⚙️ Flutter Best Practices (Mandatory for AI)

### Code Style

- Follow **Effective Dart** guidelines.
- Use **final** for immutable variables.
- Avoid deeply nested widget trees — extract into smaller widgets.
- Use **const constructors** whenever possible.
- Always type your variables — no implicit `var` for dynamic values.

### Performance

- Use `const` widgets and keys.
- Avoid rebuilding heavy widgets unnecessarily.
- Prefer `ChangeNotifier` or `ValueNotifier` for small reactive state.

### Async

- Use `Future` and `await` properly.
- Handle timeouts gracefully (e.g., `try/catch` + user feedback).

---

## 🔐 Authentication & Profile Handling

- Authentication handled via `Supabase.auth`.
- Store extra user data in `profiles` table.
- Never expose sensitive keys client-side.

**Profile Fields:**

- `display_name`
- `total_games_played`
- `total_score`
- `level`
- `streak_days`

---

## 📈 Analytics & Tracking (Future Integration)

All future analytics must be added as:

- Non-blocking background events.
- Collected in Supabase or local cache.
- Privacy-friendly (no personal tracking).

Example events:

- `game_started`
- `game_completed`
- `streak_updated`
- `level_up`

---

## 🧩 Testing Guidelines

### Unit Tests

- Validate scoring and session logic.
- Validate SupabaseService insertion.

### Widget Tests

- Test that `GameState` changes update UI.
- Test each screen route and navigation.

### Manual QA

- Validate that game sessions save to Supabase.
- Verify that the app works in both light and dark modes.

---

## 🧭 AI Behavior Guidelines

### When Generating New Code:

✅ Always:

- Reference `GUIDE.md` and `MVP.md` before starting.
- Follow naming conventions.
- Keep code modular and easily testable.
- Include minimal, descriptive comments.

❌ Never:

- Hardcode database IDs.
- Create random global state or singletons beyond `SupabaseService`.
- Modify `game_framework.dart` core logic unless explicitly requested.
- Mix UI and business logic.

---

## 🚀 Build & Deployment

### Local Development

```bash
flutter run
```

### Build Android

```bash
flutter build apk --release
```

### Build iOS

```bash
flutter build ios --release
```

### Deployment Notes

- Use Supabase environment variables via `.env`.
- Enable production mode in Supabase for public endpoints.

---

## 🧾 Summary for AI Agent

You are the **co-developer** of the RetroBrain app.
Your mission is to:

1. Maintain the structure and conventions defined above.
2. Follow Flutter’s idiomatic design and Dart best practices.
3. Use modular and testable architecture.
4. Reference the `GUIDE.md`, `MVP.md`, and all related docs before every generation.
5. Keep scalability and clarity as your top priorities.

---

### 🏁 Final Note

Your output should look like **a skilled Flutter developer wrote it by hand** — readable, consistent, and clean.
Avoid shortcuts, boilerplate, or “smart but unreadable” solutions.
When in doubt: prefer **clarity over cleverness**.
