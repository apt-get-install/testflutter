import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ResultScreen extends StatelessWidget {
  const ResultScreen({super.key});

  String _formatTime(double time) {
    int minutes = (time / 60).floor();
    int seconds = (time % 60).floor();
    int milliseconds = ((time * 100) % 100).floor();
    return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}.${milliseconds.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    final args = (ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?) ?? {};
    final double score = args['score'] ?? 0.0;
    final double best = args['best'] ?? 0.0;

    return Scaffold(
      body: Stack(
        children: [
          // Background simulation (blurry)
          Positioned.fill(
            child: Opacity(
              opacity: 0.3,
              child: Container(
                color: const Color(0xFF102216),
                child: Center(
                  child: Wrap(
                    spacing: 40,
                    runSpacing: 40,
                    children: List.generate(10, (index) => const Icon(Icons.warning, size: 80, color: Colors.brown)),
                  ),
                ),
              ),
            ),
          ),

          // Overlay
          Container(
            color: const Color(0xFF102216).withOpacity(0.9),
            child: Center(
              child: Container(
                constraints: const BoxConstraints(maxWidth: 520),
                margin: const EdgeInsets.all(24),
                padding: const EdgeInsets.all(32),
                decoration: BoxDecoration(
                  color: const Color(0xFF162A1D),
                  border: Border.all(color: const Color(0xFF28392E)),
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.5),
                      blurRadius: 50,
                    ),
                  ],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'GAME OVER',
                      style: GoogleFonts.beVietnamPro(
                        fontSize: 48,
                        fontWeight: FontWeight.w900,
                        color: const Color(0xFFFF4D4D),
                        letterSpacing: -1,
                      ),
                    ),
                    const SizedBox(height: 24),
                    _buildCharacterAvatar(),
                    const SizedBox(height: 24),
                    Text(
                      'Ouch! That was a direct hit.',
                      style: GoogleFonts.beVietnamPro(
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                        color: const Color(0xFF9CBAA6),
                      ),
                    ),
                    const SizedBox(height: 32),
                    Row(
                      children: [
                        _buildScoreBox('FINAL SCORE', score, const Color(0xFF25F46A)),
                        const SizedBox(width: 16),
                        _buildScoreBox('BEST SCORE', best, Colors.white),
                      ],
                    ),
                    const SizedBox(height: 32),
                    _buildActionButton(
                      context,
                      'TRY AGAIN',
                      Icons.replay,
                      const Color(0xFF25F46A),
                      const Color(0xFF102216),
                      () => Navigator.pushReplacementNamed(context, '/game'),
                    ),
                    const SizedBox(height: 12),
                    _buildActionButton(
                      context,
                      'BACK TO LOBBY',
                      Icons.home,
                      const Color(0xFF28392E),
                      Colors.white,
                      () => Navigator.pushNamedAndRemoveUntil(context, '/', (route) => false),
                    ),
                    const SizedBox(height: 32),
                    const Divider(color: Color(0xFF28392E)),
                    const SizedBox(height: 16),
                    Text(
                      'BRAG ABOUT YOUR SCORE',
                      style: GoogleFonts.beVietnamPro(
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFF9CBAA6),
                        letterSpacing: 2,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _buildShareButton(Icons.chat_bubble, const Color(0xFFFEE500), Colors.black),
                        const SizedBox(width: 16),
                        _buildShareButton(Icons.share, const Color(0xFF1DA1F2), Colors.white),
                        const SizedBox(width: 16),
                        _buildShareButton(Icons.link, const Color(0xFF28392E), Colors.white),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCharacterAvatar() {
    return Container(
      width: 128,
      height: 128,
      decoration: BoxDecoration(
        color: const Color(0xFF1A3324),
        shape: BoxShape.circle,
        border: Border.all(color: const Color(0xFF28392E), width: 4),
      ),
      child: const Stack(
        alignment: Alignment.center,
        children: [
          Icon(Icons.heart_broken, color: Color(0xFFFF4D4D), size: 60),
          Positioned(
            top: 10,
            right: 10,
            child: Icon(Icons.warning, color: Color(0xFFFF4D4D), size: 24),
          ),
        ],
      ),
    );
  }

  Widget _buildScoreBox(String label, double time, Color textColor) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: const Color(0xFF1A3324).withOpacity(0.5),
          border: Border.all(color: const Color(0xFF3B5443)),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: GoogleFonts.beVietnamPro(
                fontSize: 10,
                fontWeight: FontWeight.bold,
                color: const Color(0xFF9CBAA6),
                letterSpacing: 2,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              _formatTime(time),
              style: GoogleFonts.beVietnamPro(
                fontSize: 24,
                fontWeight: FontWeight.w900,
                color: textColor,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButton(BuildContext context, String text, IconData icon, Color bgColor, Color textColor, VoidCallback onPressed) {
    return SizedBox(
      width: double.infinity,
      height: 56,
      child: ElevatedButton.icon(
        onPressed: onPressed,
        icon: Icon(icon, color: textColor),
        label: Text(
          text,
          style: GoogleFonts.beVietnamPro(
            fontSize: 18,
            fontWeight: FontWeight.w900,
            color: textColor,
            letterSpacing: 1,
          ),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: bgColor,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          elevation: 0,
        ),
      ),
    );
  }

  Widget _buildShareButton(IconData icon, Color bgColor, Color iconColor) {
    return Container(
      width: 48,
      height: 48,
      decoration: BoxDecoration(
        color: bgColor,
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 10,
          ),
        ],
      ),
      child: Icon(icon, color: iconColor, size: 24),
    );
  }
}
