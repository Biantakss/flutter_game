import 'dart:async';

import 'package:flame/game.dart';
import 'package:flutter/material.dart';
import 'package:stickman/features/game/engine/game_engine.dart';

class GamePage extends StatefulWidget {
  const GamePage({super.key});

  @override
  State<GamePage> createState() => _GamePageState();
}

class _GamePageState extends State<GamePage> {
  late StickmanGame _game;
  bool _isGameOver = false;
  bool _isFinished = false;

  // Countdown
  int _countdown = 3;
  bool _countdownDone = false;
  Timer? _countdownTimer;

  @override
  void initState() {
    super.initState();
    _initGame();
    _startCountdown();
  }

  void _initGame() {
    _game = StickmanGame();
    _game.pauseEngine(); // pause dulu saat init

    _game.onGameOver = () {
      if (mounted) setState(() => _isGameOver = true);
    };
    _game.onFinish = () {
      if (mounted) setState(() => _isFinished = true);
    };
  }

  void _startCountdown() {
    _countdown = 3;
    _countdownDone = false;

    _countdownTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) return;
      setState(() => _countdown--);

      if (_countdown <= 0) {
        timer.cancel();
        setState(() => _countdownDone = true);
        _game.resumeEngine(); // mulai game setelah countdown
      }
    });
  }

  void _restartGame() {
    _countdownTimer?.cancel();
    setState(() {
      _isGameOver = false;
      _isFinished = false;
      _countdownDone = false;
      _countdown = 3;
    });
    _initGame();
    _startCountdown();
  }

  @override
  void dispose() {
    _countdownTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Game
          GameWidget(game: _game),

          // ── COUNTDOWN OVERLAY ──
          if (!_countdownDone && !_isGameOver && !_isFinished)
            _buildCountdownOverlay(),

          // ── GAME OVER OVERLAY ──
          if (_isGameOver)
            _buildOverlay(
              icon: Icons.local_fire_department_rounded,
              iconColor: Colors.deepOrangeAccent,
              title: 'GAME OVER',
              titleColor: Colors.redAccent,
              subtitle: 'You hit an obstacle!\nTry again?',
              actionLabel: 'RETRY',
              actionColor: Colors.redAccent,
            ),

          // ── FINISH OVERLAY ──
          if (_isFinished)
            _buildOverlay(
              icon: Icons.emoji_events_rounded,
              iconColor: Colors.amber,
              title: 'YOU WIN!',
              titleColor: Colors.amber,
              subtitle: 'You reached the finish line!\nPlay again?',
              actionLabel: 'PLAY AGAIN',
              actionColor: Colors.green,
            ),
        ],
      ),
    );
  }

  Widget _buildCountdownOverlay() {
    final label = _countdown > 0 ? '$_countdown' : 'GO!';
    final color = _countdown > 0 ? Colors.white : Colors.greenAccent;

    return Positioned.fill(
      child: Container(
        color: Colors.black.withOpacity(0.55),
        child: Center(
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 300),
            transitionBuilder: (child, animation) =>
                ScaleTransition(scale: animation, child: child),
            child: Text(
              label,
              key: ValueKey(label),
              style: TextStyle(
                color: color,
                fontSize: 96,
                fontWeight: FontWeight.w900,
                letterSpacing: 2,
                shadows: [
                  Shadow(color: color.withOpacity(0.6), blurRadius: 32),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildOverlay({
    required IconData icon,
    required Color iconColor,
    required String title,
    required Color titleColor,
    required String subtitle,
    required String actionLabel,
    required Color actionColor,
  }) {
    return Positioned.fill(
      child: Container(
        color: Colors.black.withOpacity(0.72),
        child: Center(
          child: Container(
            width: 340,
            padding: const EdgeInsets.symmetric(vertical: 36, horizontal: 32),
            decoration: BoxDecoration(
              color: const Color(0xFF1A1A2E),
              borderRadius: BorderRadius.circular(24),
              border: Border.all(
                color: titleColor.withOpacity(0.45),
                width: 1.6,
              ),
              boxShadow: [
                BoxShadow(
                  color: titleColor.withOpacity(0.25),
                  blurRadius: 40,
                  spreadRadius: 4,
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 72,
                  height: 72,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: iconColor.withOpacity(0.15),
                  ),
                  child: Icon(icon, color: iconColor, size: 40),
                ),
                const SizedBox(height: 18),
                Text(
                  title,
                  style: TextStyle(
                    color: titleColor,
                    fontSize: 28,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 2.5,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  subtitle,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.72),
                    fontSize: 14,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 28),
                GestureDetector(
                  onTap: _restartGame,
                  child: Container(
                    width: double.infinity,
                    height: 52,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [actionColor, actionColor.withOpacity(0.7)],
                      ),
                      borderRadius: BorderRadius.circular(14),
                      boxShadow: [
                        BoxShadow(
                          color: actionColor.withOpacity(0.4),
                          blurRadius: 16,
                          offset: const Offset(0, 6),
                        ),
                      ],
                    ),
                    child: Center(
                      child: Text(
                        actionLabel,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 1.5,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: Text(
                    'BACK TO MENU',
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.45),
                      fontSize: 12,
                      letterSpacing: 1.2,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
