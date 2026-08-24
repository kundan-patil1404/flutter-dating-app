import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';

class ComplimentIdeasPage extends StatefulWidget {
  const ComplimentIdeasPage({super.key});

  @override
  State<ComplimentIdeasPage> createState() => _ComplimentIdeasPageState();
}

class _ComplimentIdeasPageState extends State<ComplimentIdeasPage> {
  static const List<String> _categories = [
    'Sweet',
    'Playful',
    'Admiring',
    'Flirty',
    'Fun',
  ];

  String _selected = 'Sweet';

  static const Map<String, List<String>> _ideas = {
    'Sweet': [
      'Your smile is absolutely contagious 😊',
      'You have the kind of warmth that makes people feel at home.',
      'There’s something genuinely lovely about your energy.',
      'I could probably talk to you for hours and never get bored.',
      'You seem like the kind of person who makes ordinary days better.',
      'Your kindness really comes through in your profile.',
    ],
    'Playful': [
      'Okay, who gave you permission to be this photogenic?',
      'You look like someone who always has the best stories.',
      'I have a feeling you’re secretly very competitive.',
      'So… when are we starting our adventure?',
      'You definitely look like trouble — the fun kind.',
    ],
    'Admiring': [
      'There’s something really impressive about your confidence.',
      'Your profile has such a genuine energy.',
      'You seem like someone who knows what they want.',
      'Your personality really comes through in your profile.',
      'There’s something effortlessly attractive about you.',
    ],
    'Flirty': [
      'Not gonna lie, your smile stopped my scroll 😍',
      'You’re trouble, I can already tell — the good kind.',
      'If you’re as fun in person as your profile, I’m in.',
      'I think we’d make a dangerously good team ☕',
      'You’ve got a vibe I can’t quite look away from.',
      'Coffee, you, and good conversation — when’s good for you?',
    ],
    'Fun': [
      'Quick poll: pizza or tacos? This decides everything.',
      'You look like someone with an excellent karaoke song ready.',
      'Adventure buddy application is open — you in?',
      'Important question: sunrise or sunset?',
      'What’s the most spontaneous thing you’ve ever done?',
    ],
  };

  @override
  Widget build(BuildContext context) {
    final ideas = _ideas[_selected] ?? [];

    return Scaffold(
      backgroundColor: const Color(0xFFFAF8F7),
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(context),

            _buildCategoryBar(),

            Expanded(
              child: ListView.builder(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                itemCount: ideas.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: _IdeaCard(
                      text: ideas[index],
                      onTap: () {
                        Navigator.of(context).pop(ideas[index]);
                      },
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ==========================================================
  // HEADER
  // ==========================================================

  Widget _buildHeader(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 192,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFFF9E8F6), Color(0xFFF0E8FA), Color(0xFFE9EFFB)],
        ),
      ),
      child: Stack(
        children: [
          // Back button
          Positioned(
            left: 16,
            top: 10,
            child: GestureDetector(
              onTap: () {
                Navigator.of(context).pop();
              },
              child: Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.85),
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.04),
                      blurRadius: 5,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                alignment: Alignment.center,
                child: const Icon(
                  Icons.chevron_left_rounded,
                  size: 23,
                  color: Color(0xFF403B3A),
                ),
              ),
            ),
          ),

          // Header content
          Positioned(
            left: 0,
            right: 0,
            top: 48,
            child: Column(
              children: [
                _buildChatIcon(),

                const SizedBox(height: 7),

                const Text(
                  'Compliment Ideas',
                  style: TextStyle(
                    fontSize: 21,
                    fontWeight: FontWeight.w700,
                    height: 1.1,
                    color: Color(0xFF292526),
                  ),
                ),

                const SizedBox(height: 4),

                const Text(
                  'pick one to make a great first impression',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w400,
                    color: Color(0xFF817A7D),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ==========================================================
  // CHAT ICON
  // ==========================================================

  Widget _buildChatIcon() {
    return SizedBox(
      width: 60,
      height: 53,
      child: CustomPaint(painter: _ChatBubblePainter()),
    );
  }

  // ==========================================================
  // CATEGORY BAR
  // ==========================================================

  Widget _buildCategoryBar() {
    return Container(
      height: 51,
      color: const Color(0xFFFCFAF8),
      child: ListView.separated(
        physics: const BouncingScrollPhysics(),
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 7),
        itemCount: _categories.length,
        separatorBuilder: (_, __) {
          return const SizedBox(width: 7);
        },
        itemBuilder: (context, index) {
          final category = _categories[index];

          final selected = category == _selected;

          return GestureDetector(
            onTap: () {
              setState(() {
                _selected = category;
              });
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              curve: Curves.easeOut,
              padding: const EdgeInsets.symmetric(horizontal: 15),
              decoration: BoxDecoration(
                color: selected
                    ? const Color(0xFFD34C68)
                    : const Color(0xFFF8F5F3),
                borderRadius: BorderRadius.circular(18),
              ),
              alignment: Alignment.center,
              child: Text(
                category,
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
                  color: selected ? Colors.white : const Color(0xFF5E5957),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

// ============================================================
// IDEA CARD
// ============================================================

class _IdeaCard extends StatelessWidget {
  const _IdeaCard({required this.text, required this.onTap});

  final String text;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Ink(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: const Color(0xFFF0EBE9), width: 1),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.025),
                blurRadius: 4,
                offset: const Offset(0, 1),
              ),
            ],
          ),
          child: Text(
            text,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w400,
              height: 1.35,
              color: Color(0xFF3D3938),
            ),
          ),
        ),
      ),
    );
  }
}

// ============================================================
// CHAT BUBBLE PAINTER
// ============================================================

class _ChatBubblePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF171717)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.2
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final path = Path();

    path.moveTo(12, 28);

    path.cubicTo(9, 20, 13, 11, 22, 6);

    path.cubicTo(30, 1, 42, 2, 50, 7);

    path.cubicTo(58, 12, 61, 21, 58, 29);

    path.cubicTo(55, 38, 47, 42, 38, 43);

    path.lineTo(29, 50);

    path.lineTo(31, 41);

    path.cubicTo(22, 40, 15, 36, 12, 28);

    canvas.drawPath(path, paint);

    final dotPaint = Paint()
      ..color = const Color(0xFF666666)
      ..style = PaintingStyle.fill;

    canvas.drawCircle(const Offset(24, 22), 2.8, dotPaint);

    canvas.drawCircle(const Offset(35, 22), 2.8, dotPaint);

    canvas.drawCircle(const Offset(46, 22), 2.8, dotPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false;
  }
}
