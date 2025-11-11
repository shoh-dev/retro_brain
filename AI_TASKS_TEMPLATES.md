## 🧠 `AI_TASKS_TEMPLATES.md`

### Purpose

This document defines **standardized AI task templates** for GitHub Copilot (or any AI agent) to execute inside the **RetroBrain** repository.

Each task describes:

- What to build
- What files to modify or create
- What structure to follow
- What references to consult (`GUIDE.md`, `MVP.md`, `AI_AGENT_GUIDE.md`)

The agent must always maintain consistency, clarity, and Flutter best practices.

---

## ⚙️ GENERAL RULES (apply to all tasks)

Before performing **any** task, the AI Agent must:

1. **Read the following documents in order:**

   - `AI_AGENT_GUIDE.md`
   - `GUIDE.md`
   - `MVP.md`

2. **Follow Flutter & Dart guidelines:**

   - Use `const` constructors where possible
   - Keep logic outside of UI
   - Follow file/folder naming conventions
   - Keep classes small, descriptive, and testable

3. **Never modify core framework files** unless the task explicitly says so (e.g., `game_framework.dart`).

4. **Never hardcode Supabase IDs** or database URLs.

5. **Always prefer clarity over brevity** — write code as if it’s meant for a public GitHub repo.

---

## 🕹️ TASK 1 — Create a New Game

**Purpose:** Add a new brain-training game that integrates seamlessly with the `game_framework.dart` system.

### 🧩 Instructions

1. Create a new folder under:

   ```
   lib/features/games/<game_slug>/
   ```

2. Inside that folder, create:

   - `game.dart` → extends `GameBase`
   - `view.dart` → UI layout (screen, score display, animations)
   - `controller.dart` (optional) → for complex logic
   - `widgets/` → for local UI components

3. Implement the `GameBase` interface:

   ```dart
   class MyNewGame extends GameBase {
     MyNewGame()
         : super(
             gameId: 'my_new_game',
             title: 'My New Game',
             description: 'Describe what the player should do',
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
     Future<void> onStart() async {}
     @override
     Future<void> onEnd() async {}
   }
   ```

4. Update the global game registry (if exists) to include this new game.

5. Follow naming and color theme rules from `MVP.md`.

6. Add Supabase metadata to `games` table:

   ```json
   {
     "slug": "my_new_game",
     "title": "My New Game",
     "description": "Short playable description",
     "category": "memory" // or focus, attention, etc.
   }
   ```

---

## 🧭 TASK 2 — Add New Screen (Dashboard, Profile, etc.)

**Purpose:** Create a new UI screen that follows the app’s visual and architectural standards.

### 🧩 Instructions

1. Place the new screen under the appropriate feature:

   ```
   lib/features/<feature_name>/screens/<screen_name>.dart
   ```

2. Use this structure:

   ```dart
   class DashboardScreen extends StatelessWidget {
     const DashboardScreen({super.key});

     @override
     Widget build(BuildContext context) {
       return Scaffold(
         appBar: AppBar(title: const Text('Dashboard')),
         body: Padding(
           padding: const EdgeInsets.all(16),
           child: Column(
             crossAxisAlignment: CrossAxisAlignment.start,
             children: const [
               Text('Welcome back!', style: TextStyle(fontSize: 22)),
               SizedBox(height: 12),
               Expanded(child: GameListView()),
             ],
           ),
         ),
       );
     }
   }
   ```

3. All screens should:

   - Use **Material 3**
   - Support both **light** and **dark** modes
   - Use **responsive design** for small and large devices

4. Register the route in `routes.dart`.

---

## 💾 TASK 3 — Add New Supabase Model

**Purpose:** Add or update a data model representing a Supabase table.

### 🧩 Instructions

1. Create a new file in:

   ```
   lib/core/models/<model_name>.dart
   ```

2. Define a model class with:

   - Immutable fields (`final`)
   - A constructor
   - `fromJson()` and `toJson()` methods

   ```dart
   class FocusRecord {
     final String id;
     final String userId;
     final int score;
     final int duration;
     final DateTime createdAt;

     FocusRecord({
       required this.id,
       required this.userId,
       required this.score,
       required this.duration,
       required this.createdAt,
     });

     factory FocusRecord.fromJson(Map<String, dynamic> json) => FocusRecord(
           id: json['id'],
           userId: json['user_id'],
           score: json['score'],
           duration: json['duration'],
           createdAt: DateTime.parse(json['created_at']),
         );

     Map<String, dynamic> toJson() => {
           'id': id,
           'user_id': userId,
           'score': score,
           'duration': duration,
           'created_at': createdAt.toIso8601String(),
         };
   }
   ```

3. Update the relevant Supabase service method to use this model.

4. Always refer to database schema in `GUIDE.md` → _Database section_.

---

## 🔗 TASK 4 — Implement Supabase Query or Service

**Purpose:** Add or modify a Supabase data fetch, insert, or update function.

### 🧩 Instructions

1. Locate:

   ```
   lib/core/services/supabase_service.dart
   ```

2. Create a clear async method:

   ```dart
   Future<void> saveGameSession(GameSession session) async {
     try {
       await _client.from('game_sessions').insert(session.toJson());
     } catch (e, st) {
       debugPrint('Error saving session: $e\n$st');
     }
   }
   ```

3. Always wrap network operations in try/catch blocks.

4. Never expose Supabase URLs or keys.

5. Keep all service logic **framework-agnostic** (no UI dependencies).

---

## 🎨 TASK 5 — Create UI Widget

**Purpose:** Add a reusable widget under `/widgets/` or inside a local feature.

### 🧩 Instructions

1. Follow naming:

   ```
   lib/widgets/<widget_name>.dart
   ```

2. Use clean, composable widget patterns:

   ```dart
   class GameScoreCard extends StatelessWidget {
     final String title;
     final int score;
     final VoidCallback onTap;

     const GameScoreCard({
       required this.title,
       required this.score,
       required this.onTap,
       super.key,
     });

     @override
     Widget build(BuildContext context) {
       return InkWell(
         onTap: onTap,
         child: Container(
           padding: const EdgeInsets.all(16),
           decoration: BoxDecoration(
             color: Colors.grey[900],
             borderRadius: BorderRadius.circular(16),
           ),
           child: Row(
             mainAxisAlignment: MainAxisAlignment.spaceBetween,
             children: [
               Text(title, style: const TextStyle(color: Colors.white, fontSize: 18)),
               Text('$score pts', style: const TextStyle(color: Colors.greenAccent, fontSize: 18)),
             ],
           ),
         ),
       );
     }
   }
   ```

3. Use **const** widgets and avoid unnecessary rebuilds.

4. Keep UI **stateless** unless explicitly needed.

---

## 🧩 TASK 6 — Add Game Result or Summary Screen

**Purpose:** Display post-game results and save data.

### 🧩 Instructions

1. Create a new screen:

   ```
   lib/features/games/<game_slug>/result_screen.dart
   ```

2. Display score, duration, and performance summary.

   ```dart
   class MemoryMatrixResultScreen extends StatelessWidget {
     final int score;
     final Duration duration;

     const MemoryMatrixResultScreen({
       required this.score,
       required this.duration,
       super.key,
     });

     @override
     Widget build(BuildContext context) {
       return Scaffold(
         backgroundColor: Colors.black,
         body: Center(
           child: Column(
             mainAxisAlignment: MainAxisAlignment.center,
             children: [
               Text('Your Score: $score', style: const TextStyle(color: Colors.white, fontSize: 28)),
               const SizedBox(height: 20),
               Text('Time: ${duration.inSeconds}s', style: const TextStyle(color: Colors.grey, fontSize: 20)),
               const SizedBox(height: 30),
               ElevatedButton(
                 onPressed: () => Navigator.pop(context),
                 child: const Text('Back to Games'),
               )
             ],
           ),
         ),
       );
     }
   }
   ```

3. When the user finishes a game, call:

   ```dart
   SupabaseService().saveGameSession(
     GameSession(
       id: const Uuid().v4(),
       userId: currentUser.id,
       gameId: 'memory_matrix',
       score: state.score,
       durationSeconds: state.elapsed.inSeconds,
       completed: true,
     ),
   );
   ```

---

## 🔄 TASK 7 — Add App-Wide Feature (e.g., Streak, Level System)

**Purpose:** Add non-game features to enhance user engagement.

### 🧩 Instructions

1. Implement new data model under `/core/models/`.
2. Add logic to `/core/services/`.
3. Update UI in `/features/dashboard/` or `/features/profile/`.
4. Keep logic modular and data-driven.
5. If feature needs new DB columns → reflect that in the SQL schema section of `GUIDE.md`.

---

## 🧰 TASK 8 — Refactor Existing Code

**Purpose:** Improve code readability, structure, or reusability **without changing functionality**.

### 🧩 Instructions

1. Run static analysis (`flutter analyze`) first.
2. Apply the following:

   - Replace `var` with `final` where possible
   - Move constants to `/core/utils/constants.dart`
   - Extract repeated UI into widgets
   - Keep files under 300 lines

3. Ensure **no behavior is altered**.

---

## 📈 TASK 9 — Add Unit or Widget Test

**Purpose:** Add tests for reliability and regression protection.

### 🧩 Instructions

1. Place tests in:

   ```
   test/<feature_name>/<file_name>_test.dart
   ```

2. Use patterns:

   ```dart
   test('GameState updates correctly on scoring', () {
     final state = GameState();
     state.addScore(10);
     expect(state.score, 10);
   });
   ```

3. Include at least:

   - One unit test per new service or logic file.
   - One widget test per major UI feature.

---

## 📜 TASK 10 — Add Documentation or Comments

**Purpose:** Help future AI and human developers understand the codebase.

### 🧩 Instructions

- Use Dartdoc style for public classes:

  ```dart
  /// The controller responsible for managing game logic.
  /// Handles timing, scoring, and level progression.
  class GameController {}
  ```

- Add small inline comments for logic-heavy sections.
- Update `GUIDE.md` or `AI_AGENT_GUIDE.md` if architectural changes occur.

---

## 🧾 SUMMARY

| Task | Description                 | Output Folder                      |
| ---- | --------------------------- | ---------------------------------- |
| 1    | Add new game                | `/lib/features/games/<slug>/`      |
| 2    | Add new screen              | `/lib/features/<feature>/screens/` |
| 3    | Add Supabase model          | `/lib/core/models/`                |
| 4    | Add Supabase service method | `/lib/core/services/`              |
| 5    | Add reusable widget         | `/lib/widgets/`                    |
| 6    | Add game result screen      | `/lib/features/games/<slug>/`      |
| 7    | Add engagement feature      | `/core/` + `/features/`            |
| 8    | Refactor code               | Anywhere                           |
| 9    | Add tests                   | `/test/`                           |
| 10   | Add documentation           | `/docs/` or inline                 |

---

## 🧭 Final Agent Reminder

You are **not just writing code** — you are contributing to a long-term maintainable Flutter project.
Before generating anything:

- Re-read `AI_AGENT_GUIDE.md`
- Confirm file location & purpose
- Follow **Flutter + Dart official style guides**
- Keep code **clean, scalable, and production-ready**

> 🪶 “Consistency beats cleverness. Clarity beats compression.”
> – RetroBrain Dev Philosophy
