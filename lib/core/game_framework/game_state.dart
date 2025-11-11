import 'package:flutter/foundation.dart';

/// Base state shared across all games.
/// Individual games can extend this with their own properties.
class GameState extends ChangeNotifier {
  bool _isRunning = false;
  bool _isPaused = false;
  int _score = 0;
  Duration _elapsed = Duration.zero;
  DateTime? _startedAt;

  bool get isRunning => _isRunning;
  bool get isPaused => _isPaused;
  int get score => _score;
  Duration get elapsed => _elapsed;

  void start() {
    _isRunning = true;
    _isPaused = false;
    _startedAt = DateTime.now();
    notifyListeners();
  }

  void pause() {
    _isPaused = true;
    notifyListeners();
  }

  void resume() {
    _isPaused = false;
    notifyListeners();
  }

  void end() {
    _isRunning = false;
    _elapsed = DateTime.now().difference(_startedAt ?? DateTime.now());
    notifyListeners();
  }

  void increaseScore([int points = 1]) {
    _score += points;
    notifyListeners();
  }

  void reset() {
    _isRunning = false;
    _isPaused = false;
    _score = 0;
    _elapsed = Duration.zero;
    _startedAt = null;
    notifyListeners();
  }
}
