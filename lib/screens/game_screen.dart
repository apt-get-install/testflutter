import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../widgets/character_widget.dart';
import '../widgets/poop_widget.dart';
import '../models/poop_data.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> with SingleTickerProviderStateMixin {
  late Ticker _ticker;
  double _time = 0.0;
  double _lastUpdateTime = 0.0;

  // Player state
  double _playerX = 0.5; // 0.0 to 1.0
  final double _playerWidth = 0.1;
  final double _playerSpeed = 0.8; // Screens per second
  bool _moveLeft = false;
  bool _moveRight = false;

  // Game state
  List<PoopData> _poops = [];
  double _spawnTimer = 0.0;
  double _difficulty = 1.0;
  int _lives = 3;
  bool _isGameOver = false;

  final Random _random = Random();

  @override
  void initState() {
    super.initState();
    _ticker = createTicker(_onTick);
    _ticker.start();
  }

  @override
  void dispose() {
    _ticker.dispose();
    super.dispose();
  }

  void _onTick(Duration elapsed) {
    if (_isGameOver) return;

    double currentTime = elapsed.inMicroseconds / 1000000.0;
    double dt = currentTime - _lastUpdateTime;
    if (dt > 0.1) dt = 0.1; // Cap dt to prevent huge jumps
    _lastUpdateTime = currentTime;

    setState(() {
      _time += dt;

      // Update difficulty every 10 seconds
      _difficulty = 1.0 + (_time / 10.0);

      // Update player position
      if (_moveLeft) {
        _playerX -= _playerSpeed * dt;
      }
      if (_moveRight) {
        _playerX += _playerSpeed * dt;
      }
      _playerX = _playerX.clamp(0.05, 0.95);

      // Spawn poops
      _spawnTimer -= dt;
      if (_spawnTimer <= 0) {
        _poops.add(PoopData(
          x: _random.nextDouble() * 0.9 + 0.05,
          y: -0.1,
          speed: 0.3 + _random.nextDouble() * 0.3 * _difficulty,
          size: 20 + _random.nextDouble() * 20,
        ));
        _spawnTimer = 1.0 / (1.5 * _difficulty);
      }

      // Update poops
      for (var i = _poops.length - 1; i >= 0; i--) {
        _poops[i].y += _poops[i].speed * dt;

        // Collision detection
        if (_checkCollision(_poops[i])) {
          _onHit();
          _poops.removeAt(i);
          continue;
        }

        // Remove off-screen poops
        if (_poops[i].y > 1.1) {
          _poops.removeAt(i);
        }
      }
    });
  }

  bool _checkCollision(PoopData poop) {
    // Simple AABB collision
    // Player is roughly at bottom (0.85 to 0.95 in Y)
    double playerY = 0.9;
    double playerHeight = 0.1;

    bool hitX = (poop.x - _playerX).abs() < (_playerWidth / 2 + 0.02);
    bool hitY = (poop.y - playerY).abs() < (playerHeight / 2 + 0.02);

    return hitX && hitY;
  }

  void _onHit() {
    setState(() {
      _lives--;
      if (_lives <= 0) {
        _gameOver();
      }
    });
  }

  void _gameOver() async {
    _isGameOver = true;
    _ticker.stop();

    // Save score if it's the best
    final prefs = await SharedPreferences.getInstance();
    double currentBest = prefs.getDouble('best_score') ?? 0.0;
    if (_time > currentBest) {
      await prefs.setDouble('best_score', _time);
    }

    if (mounted) {
      Navigator.pushReplacementNamed(
        context,
        '/result',
        arguments: {'score': _time, 'best': max(_time, currentBest)}
      );
    }
  }

  String _formatTime(double time) {
    int minutes = (time / 60).floor();
    int seconds = (time % 60).floor();
    int milliseconds = ((time * 100) % 100).floor();
    return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}.${milliseconds.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: RawKeyboardListener(
        focusNode: FocusNode()..requestFocus(),
        onKey: (event) {
          if (event is RawKeyDownEvent) {
            if (event.logicalKey == LogicalKeyboardKey.arrowLeft || event.logicalKey == LogicalKeyboardKey.keyA) {
              _moveLeft = true;
            } else if (event.logicalKey == LogicalKeyboardKey.arrowRight || event.logicalKey == LogicalKeyboardKey.keyD) {
              _moveRight = true;
            } else if (event.logicalKey == LogicalKeyboardKey.escape) {
              Navigator.pop(context);
            }
          } else if (event is RawKeyUpEvent) {
            if (event.logicalKey == LogicalKeyboardKey.arrowLeft || event.logicalKey == LogicalKeyboardKey.keyA) {
              _moveLeft = false;
            } else if (event.logicalKey == LogicalKeyboardKey.arrowRight || event.logicalKey == LogicalKeyboardKey.keyD) {
              _moveRight = false;
            }
          }
        },
        child: Container(
          decoration: const BoxDecoration(color: Color(0xFF0A0A0A)),
          child: SafeArea(
            child: Column(
              children: [
                _buildHeader(),
                Expanded(
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      return Stack(
                        children: [
                          // Background grid or effect
                          Positioned.fill(
                            child: Opacity(
                              opacity: 0.1,
                              child: Container(
                                decoration: const BoxDecoration(
                                  image: DecorationImage(
                                    image: NetworkImage('https://lh3.googleusercontent.com/aida-public/AB6AXuA8AU-8zIJGrwbh2VFAh8UAnFYorCItz8HLPC5QY78VtmuxC4XoOZfMLyzi0P29YeBcJkzN60ProUcUwo1bSvva4zUwBDx7mP9lbxBkZ-8ybRtkVFEjNnKVoosQhvL9cS77rGktp3mZLR2_97ZzitaVQhyn-73dtuKJsrkMTuB_kgGL1KPRVIQOXTj1YRha9Y4ai2qq4DOpQGpFweJhAd3liVWDaSTa6SZxlYJ7-tKsldx6XDH6fMf1jc8sfDxXAis4fJX6kvkpTks'),
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                            ),
                          ),

                          // Poops
                          ..._poops.map((poop) => Positioned(
                            left: poop.x * constraints.maxWidth - (poop.size / 2),
                            top: poop.y * constraints.maxHeight,
                            child: PoopWidget(size: poop.size),
                          )),

                          // Player
                          Positioned(
                            left: _playerX * constraints.maxWidth - 20,
                            bottom: 40,
                            child: const CharacterWidget(scale: 1.2),
                          ),

                          // Touch controls for mobile
                          _buildTouchControls(),
                        ],
                      );
                    },
                  ),
                ),
                _buildFooter(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    String formatted = _formatTime(_time);
    String seconds = formatted.split('.')[0];
    String ms = formatted.split('.')[1];

    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Health
          SizedBox(
            width: 150,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(Icons.favorite, color: Color(0xFF25F46A), size: 16),
                    const SizedBox(width: 8),
                    Text(
                      'HEALTH',
                      style: GoogleFonts.beVietnamPro(fontSize: 10, fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: LinearProgressIndicator(
                    value: _lives / 3.0,
                    backgroundColor: Colors.white.withOpacity(0.05),
                    valueColor: const AlwaysStoppedAnimation(Color(0xFF25F46A)),
                    minHeight: 8,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '$_lives / 3 LIVES',
                  style: GoogleFonts.beVietnamPro(fontSize: 10, color: Colors.white.withOpacity(0.6)),
                ),
              ],
            ),
          ),

          // Timer
          Column(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.05),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.white.withOpacity(0.1)),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.baseline,
                  textBaseline: TextBaseline.alphabetic,
                  children: [
                    Text(
                      seconds,
                      style: GoogleFonts.beVietnamPro(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFF25F46A),
                        fontFeatures: const [FontFeature.tabularFigures()],
                      ),
                    ),
                    Text(
                      '.$ms',
                      style: GoogleFonts.beVietnamPro(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFF25F46A).withOpacity(0.7),
                        fontFeatures: const [FontFeature.tabularFigures()],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'SURVIVAL TIME',
                style: GoogleFonts.beVietnamPro(
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                  color: Colors.white.withOpacity(0.4),
                  letterSpacing: 2,
                ),
              ),
            ],
          ),

          // Pause button
          IconButton(
            onPressed: () => Navigator.pop(context),
            icon: const Icon(Icons.pause, color: Colors.white),
            style: IconButton.styleFrom(
              backgroundColor: Colors.white.withOpacity(0.05),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTouchControls() {
    return Positioned.fill(
      child: Row(
        children: [
          Expanded(
            child: GestureDetector(
              onTapDown: (_) => setState(() => _moveLeft = true),
              onTapUp: (_) => setState(() => _moveLeft = false),
              onTapCancel: () => setState(() => _moveLeft = false),
              child: Container(color: Colors.transparent),
            ),
          ),
          Expanded(
            child: GestureDetector(
              onTapDown: (_) => setState(() => _moveRight = true),
              onTapUp: (_) => setState(() => _moveRight = false),
              onTapCancel: () => setState(() => _moveRight = false),
              child: Container(color: Colors.transparent),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFooter() {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              const Icon(Icons.double_arrow, color: Colors.white30, size: 14),
              const SizedBox(width: 8),
              Text(
                'ACTIVE SESSION',
                style: GoogleFonts.beVietnamPro(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.white30),
              ),
              const SizedBox(width: 24),
              Text(
                'DIFFICULTY',
                style: GoogleFonts.beVietnamPro(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.white30),
              ),
              const SizedBox(width: 8),
              _buildDifficultyDots(),
            ],
          ),
          Row(
            children: [
              _buildSfxButton(Icons.volume_up, 'SFX'),
              const SizedBox(width: 24),
              _buildSfxButton(Icons.music_note, 'MUSIC'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDifficultyDots() {
    int dots = (_difficulty).floor().clamp(1, 5);
    return Row(
      children: List.generate(3, (index) {
        bool active = index < dots;
        return Container(
          width: 12,
          height: 4,
          margin: const EdgeInsets.only(right: 4),
          decoration: BoxDecoration(
            color: active ? const Color(0xFF25F46A) : const Color(0x3325F46A),
            borderRadius: BorderRadius.circular(2),
          ),
        );
      }),
    );
  }

  Widget _buildSfxButton(IconData icon, String label) {
    return Row(
      children: [
        Text(
          label,
          style: GoogleFonts.beVietnamPro(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.white30),
        ),
        const SizedBox(width: 8),
        Icon(icon, color: Colors.white30, size: 18),
      ],
    );
  }
}
