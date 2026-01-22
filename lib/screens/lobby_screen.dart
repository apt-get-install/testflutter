import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../widgets/character_widget.dart';

class LobbyScreen extends StatefulWidget {
  const LobbyScreen({super.key});

  @override
  State<LobbyScreen> createState() => _LobbyScreenState();
}

class _LobbyScreenState extends State<LobbyScreen> {
  double _bestScore = 0.0;

  @override
  void initState() {
    super.initState();
    _loadBestScore();
  }

  Future<void> _loadBestScore() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _bestScore = prefs.getDouble('best_score') ?? 0.0;
    });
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
      body: Container(
        decoration: const BoxDecoration(
          gradient: RadialGradient(
            center: Alignment.center,
            radius: 1.5,
            colors: [Color(0xFF1A3A2A), Color(0xFF102216)],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              _buildHeader(),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
                  child: Center(
                    child: Container(
                      constraints: const BoxConstraints(maxWidth: 1200),
                      child: Wrap(
                        alignment: WrapAlignment.center,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        spacing: 40,
                        runSpacing: 40,
                        children: [
                          _buildCharacterPreview(),
                          _buildPlayMenu(context),
                          _buildInfoSection(),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              _buildFooter(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      decoration: BoxDecoration(
        color: const Color(0xFF102216).withOpacity(0.5),
        border: Border(
          bottom: BorderSide(color: const Color(0xFF25F46A).withOpacity(0.1)),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              const Icon(Icons.grid_view_rounded, color: Color(0xFF25F46A), size: 32),
              const SizedBox(width: 12),
              Text(
                'PD24',
                style: GoogleFonts.beVietnamPro(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(width: 8),
              Text(
                'v1.0.2',
                style: GoogleFonts.beVietnamPro(
                  fontSize: 12,
                  color: const Color(0xFF25F46A).withOpacity(0.7),
                ),
              ),
            ],
          ),
          Row(
            children: [
              _buildNavButton(Icons.vibration),
              const SizedBox(width: 8),
              _buildNavButton(Icons.settings),
              const SizedBox(width: 8),
              _buildNavButton(Icons.help_outline),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildNavButton(IconData icon) {
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: const Color(0xFF25F46A).withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Icon(icon, color: const Color(0xFF25F46A), size: 20),
    );
  }

  Widget _buildCharacterPreview() {
    return Container(
      width: 250,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFF102216).withOpacity(0.4),
        border: Border.all(color: const Color(0xFF25F46A).withOpacity(0.2)),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Text(
            'ACTIVE CHARACTER',
            style: GoogleFonts.beVietnamPro(
              fontSize: 10,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF25F46A),
              letterSpacing: 2,
            ),
          ),
          const SizedBox(height: 20),
          Container(
            height: 280,
            width: double.infinity,
            decoration: BoxDecoration(
              color: const Color(0xFF1A2E22),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.white.withOpacity(0.05)),
            ),
            child: Stack(
              alignment: Alignment.center,
              children: [
                const CharacterWidget(scale: 1.5),
                Positioned(
                  bottom: 20,
                  child: Column(
                    children: [
                      Text(
                        'Classic Jolaman',
                        style: GoogleFonts.beVietnamPro(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        'Standard Edition',
                        style: GoogleFonts.beVietnamPro(
                          fontSize: 12,
                          color: const Color(0xFF25F46A).withOpacity(0.6),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton(
              onPressed: () {},
              style: OutlinedButton.styleFrom(
                backgroundColor: const Color(0xFF25F46A).withOpacity(0.1),
                side: BorderSide(color: const Color(0xFF25F46A).withOpacity(0.3)),
                padding: const EdgeInsets.symmetric(vertical: 12),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              ),
              child: Text(
                'CHANGE SKIN',
                style: GoogleFonts.beVietnamPro(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF25F46A),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPlayMenu(BuildContext context) {
    return Container(
      width: 400,
      child: Column(
        children: [
          Text(
            '똥피하기',
            style: GoogleFonts.notoSansKr(
              fontSize: 64,
              fontWeight: FontWeight.black,
              color: const Color(0xFF25F46A),
              fontStyle: FontStyle.italic,
              shadows: [
                const Shadow(color: Color(0x6625F46A), blurRadius: 15),
              ],
            ),
          ),
          Text(
            '2024',
            style: GoogleFonts.beVietnamPro(
              fontSize: 36,
              fontWeight: FontWeight.w900,
              letterSpacing: 8,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'THE ULTIMATE REMAKE',
            style: GoogleFonts.beVietnamPro(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: const Color(0xFF25F46A).withOpacity(0.4),
              letterSpacing: 4,
              fontStyle: FontStyle.italic,
            ),
          ),
          const SizedBox(height: 48),
          GestureDetector(
            onTap: () => Navigator.pushNamed(context, '/game'),
            child: Container(
              height: 80,
              decoration: BoxDecoration(
                color: const Color(0xFF25F46A),
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF25F46A).withOpacity(0.4),
                    blurRadius: 30,
                  ),
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.play_arrow_rounded, color: Color(0xFF102216), size: 40),
                  const SizedBox(width: 12),
                  Text(
                    'START GAME',
                    style: GoogleFonts.beVietnamPro(
                      fontSize: 24,
                      fontWeight: FontWeight.w900,
                      color: const Color(0xFF102216),
                      letterSpacing: 2,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: const Color(0xFF102216).withOpacity(0.6),
              border: Border.all(color: const Color(0xFF25F46A).withOpacity(0.2)),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'PERSONAL BEST',
                      style: GoogleFonts.beVietnamPro(
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFF25F46A).withOpacity(0.6),
                        letterSpacing: 2,
                      ),
                    ),
                    const Icon(Icons.emoji_events, color: Color(0xFF25F46A), size: 16),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  _formatTime(_bestScore),
                  style: GoogleFonts.beVietnamPro(
                    fontSize: 36,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 8),
                ClipRRect(
                  borderRadius: BorderRadius.circular(2),
                  child: LinearProgressIndicator(
                    value: 0.75,
                    backgroundColor: const Color(0xFF25F46A).withOpacity(0.1),
                    valueColor: const AlwaysStoppedAnimation(Color(0xFF25F46A)),
                    minHeight: 4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoSection() {
    return Container(
      width: 250,
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: const Color(0xFF102216).withOpacity(0.4),
              border: Border.all(color: const Color(0xFF25F46A).withOpacity(0.2)),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(Icons.keyboard_outlined, color: Color(0xFF25F46A), size: 20),
                    const SizedBox(width: 8),
                    Text(
                      'CONTROLS',
                      style: GoogleFonts.beVietnamPro(
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFF25F46A),
                        letterSpacing: 2,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                _buildControlRow(Icons.arrow_back, Icons.arrow_forward, 'Arrow keys to dodge'),
                const SizedBox(height: 16),
                _buildControlRowText('ESC', 'Pause menu'),
                const SizedBox(height: 24),
                const Divider(color: Color(0x1A25F46A)),
                const SizedBox(height: 16),
                Text(
                  'Avoid the falling "objects" for as long as possible. Difficulty increases every 10 seconds.',
                  style: GoogleFonts.beVietnamPro(
                    fontSize: 11,
                    color: Colors.white.withOpacity(0.4),
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFF25F46A).withOpacity(0.05),
              border: Border.all(color: const Color(0xFF25F46A).withOpacity(0.1)),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Global Rank',
                  style: GoogleFonts.beVietnamPro(
                    fontSize: 12,
                    color: Colors.white.withOpacity(0.6),
                  ),
                ),
                Text(
                  '#1,422',
                  style: GoogleFonts.beVietnamPro(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF25F46A),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildControlRow(IconData icon1, IconData icon2, String label) {
    return Row(
      children: [
        Row(
          children: [
            _buildKeyIcon(icon1),
            const SizedBox(width: 4),
            _buildKeyIcon(icon2),
          ],
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Text(
            label,
            style: GoogleFonts.beVietnamPro(
              fontSize: 13,
              fontWeight: FontWeight.w500,
              color: Colors.white.withOpacity(0.8),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildControlRowText(String key, String label) {
    return Row(
      children: [
        Container(
          width: 40,
          height: 32,
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.1),
            border: Border.all(color: Colors.white.withOpacity(0.2)),
            borderRadius: BorderRadius.circular(6),
          ),
          alignment: Alignment.center,
          child: Text(
            key,
            style: GoogleFonts.beVietnamPro(fontSize: 10, fontWeight: FontWeight.bold),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Text(
            label,
            style: GoogleFonts.beVietnamPro(
              fontSize: 13,
              fontWeight: FontWeight.w500,
              color: Colors.white.withOpacity(0.8),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildKeyIcon(IconData icon) {
    return Container(
      width: 32,
      height: 32,
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.1),
        border: Border.all(color: Colors.white.withOpacity(0.2)),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Icon(icon, color: Colors.white, size: 16),
    );
  }

  Widget _buildFooter() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
      decoration: BoxDecoration(
        color: const Color(0xFF102216).withOpacity(0.8),
        border: Border(
          top: BorderSide(color: const Color(0xFF25F46A).withOpacity(0.1)),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            '© 2024 JOLAMAN STUDIOS. ALL RIGHTS RESERVED.',
            style: GoogleFonts.beVietnamPro(
              fontSize: 10,
              color: Colors.white.withOpacity(0.3),
              letterSpacing: 2,
            ),
          ),
          Row(
            children: [
              _buildFooterLink('Privacy'),
              const SizedBox(width: 24),
              _buildFooterLink('Leaderboard'),
              const SizedBox(width: 24),
              _buildFooterLink('Discord'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildFooterLink(String text) {
    return Text(
      text.toUpperCase(),
      style: GoogleFonts.beVietnamPro(
        fontSize: 10,
        fontWeight: FontWeight.bold,
        color: Colors.white.withOpacity(0.4),
        letterSpacing: 1,
        decoration: TextDecoration.underline,
        decorationColor: const Color(0xFF25F46A).withOpacity(0.3),
      ),
    );
  }
}
