import 'package:flutter/widgets.dart';
import 'game_state.dart';

/// Abstract contract every game must implement.
/// Defines how the game should start, pause, resume, and end.
abstract class GameBase {
  /// Game metadata
  final String gameId;
  final String title;
  final String description;

  GameBase({
    required this.gameId,
    required this.title,
    required this.description,
  });

  /// Builds the game widget (UI).
  Widget buildGame(BuildContext context, GameState state);

  /// Called once before the game starts.
  Future<void> onStart();

  /// Called when user pauses the game (e.g., leaves app or training flow).
  Future<void> onPause();

  /// Called when resuming the game.
  Future<void> onResume();

  /// Called when the game finishes (time out, user completes, etc.).
  Future<void> onEnd();

  /// Called when user restarts the same game.
  Future<void> onRestart() async {
    await onEnd();
    await onStart();
  }
}
