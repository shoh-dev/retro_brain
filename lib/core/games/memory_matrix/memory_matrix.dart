import 'package:flutter/material.dart';
import '../../game_framework/game_framework.dart';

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
    // Initialize grid, choose random tiles
    debugPrint('Memory Matrix Started');
  }

  @override
  Future<void> onPause() async {
    debugPrint('Memory Matrix Paused');
  }

  @override
  Future<void> onResume() async {
    debugPrint('Memory Matrix Resumed');
  }

  @override
  Future<void> onEnd() async {
    debugPrint('Memory Matrix Ended');
  }
}
