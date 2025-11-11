import 'dart:async';
import 'game_base.dart';
import 'game_state.dart';

/// Manages lifecycle of any given game.
class GameController {
  final GameBase game;
  final GameState state;

  Timer? _timer;
  Duration _tickInterval = const Duration(milliseconds: 100);

  GameController({
    required this.game,
    required this.state,
  });

  Future<void> startGame() async {
    state.reset();
    await game.onStart();
    state.start();
    _startTimer();
  }

  void _startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(_tickInterval, (_) {
      if (state.isRunning && !state.isPaused) {
        // You can trigger periodic updates if needed.
      }
    });
  }

  Future<void> pauseGame() async {
    if (!state.isRunning) return;
    await game.onPause();
    state.pause();
  }

  Future<void> resumeGame() async {
    if (!state.isPaused) return;
    await game.onResume();
    state.resume();
  }

  Future<void> endGame() async {
    await game.onEnd();
    state.end();
    _timer?.cancel();
  }

  void dispose() {
    _timer?.cancel();
  }
}
