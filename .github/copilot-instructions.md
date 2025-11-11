## Repo-specific Copilot instructions — RetroBrain

Quick mission (read first):
- Read these files in order before editing: `AI_AGENT_GUIDE.md`, `AI_TASKS_TEMPLATES.md`, `GUIDE.md`.
- Then inspect `lib/core/game_framework/` and the example game at `lib/core/games/memory_matrix/memory_matrix.dart`.

What you must know (architecture highlights):
- Game engine: `lib/core/game_framework/` exports `game_base.dart`, `game_state.dart`, `game_controller.dart`.
- Games in this codebase live under `lib/core/games/<game_slug>/` (see `memory_matrix` as canonical example).
- `GameBase` implementations must implement lifecycle methods: `onStart()`, `onPause()`, `onResume()`, `onEnd()` and `Widget buildGame(BuildContext, GameState)`.
- `GameController` (in `game_controller.dart`) manages lifecycle and timer; `GameState` holds `score`, running/paused flags, and elapsed time.

Concrete conventions and examples:
- Game ID slug: use snake_case `gameId`, e.g. `memory_matrix` (see `MemoryMatrixGame` in `lib/core/games/memory_matrix/memory_matrix.dart`).
- UI reads reactive values from `GameState` (example: `state.score` used in `buildGame`).
- Keep UI and game logic separated: UI in `buildGame` / view files; complex logic in controllers or `onStart`/`onEnd`.

Build, test, and debug (exact commands):
- Install deps: `flutter pub get`.
- Run locally: `flutter run` (add `-d <device>` to target specific device/emulator).
- Analyze: `flutter analyze`.
- Tests: `flutter test`.
- Android release: `flutter build apk --release`.
- iOS release: `flutter build ios --release` (macOS + Xcode required).

Supabase & services:
- `supabase_flutter` is listed in `pubspec.yaml`. Expect service code under `lib/core/services/` (e.g. `supabase_service.dart`) — follow patterns in `AI_AGENT_GUIDE.md` and `GUIDE.md` for insert shapes.
- Do not hardcode keys or table IDs; follow existing models/docs for column names (`profiles`, `games`, `game_sessions`, `scores`).

When adding a new game (minimal checklist):
1. Create `lib/core/games/<slug>/game.dart` (or follow the memory_matrix file layout).
2. Extend `GameBase` and implement lifecycle methods and `buildGame`.
3. Keep stateful logic in a controller or in `onStart`/`onEnd`.
4. Persist sessions on `onEnd()` to Supabase using the existing schema.

Do not change core engine files (`lib/core/game_framework/*`) unless explicitly requested and documented.

If something is ambiguous: point to these files in your PR and include a brief rationale for any API change (link to `GUIDE.md` and `AI_AGENT_GUIDE.md`).

If you find other AI guidance files in the repo, prefer them in this order: `AI_AGENT_GUIDE.md`, `AI_TASKS_TEMPLATES.md`, then `GUIDE.md` when merging or updating instructions.

---
If anything in this file is unclear, tell me which section you want expanded (lifecycle, Supabase model, or where to place new UI files) and I'll iterate.
