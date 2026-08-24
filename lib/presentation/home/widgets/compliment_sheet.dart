import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../pages/compliment_ideas_page.dart';

class ComplimentSheet extends StatefulWidget {
  const ComplimentSheet({
    super.key,
    required this.profileName,
  });

  final String profileName;

  static Future<void> show(
      BuildContext context, {
        required String profileName,
      }) {
    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      barrierColor: Colors.black.withOpacity(0.35),
      builder: (_) {
        return ComplimentSheet(
          profileName: profileName,
        );
      },
    );
  }

  @override
  State<ComplimentSheet> createState() => _ComplimentSheetState();
}

class _ComplimentSheetState extends State<ComplimentSheet> {
  final TextEditingController _controller = TextEditingController();

  static const int _maxChars = 140;

  bool _roseSelected = true;
  bool _giftSelected = false;
  bool _sent = false;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  bool get _canSend {
    return _controller.text.trim().isNotEmpty && !_sent;
  }

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;

    return AnimatedPadding(
      duration: const Duration(milliseconds: 200),
      curve: Curves.easeOut,
      padding: EdgeInsets.only(
        bottom: bottomInset,
      ),
      child: SafeArea(
        top: false,
        child: Container(
          constraints: BoxConstraints(
            maxHeight: MediaQuery.of(context).size.height * 0.72,
          ),
          decoration: const BoxDecoration(
            color: Color(0xFFFCF9F7),
            borderRadius: BorderRadius.vertical(
              top: Radius.circular(28),
            ),
          ),
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(
              20,
              10,
              20,
              18,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHandle(),

                const SizedBox(height: 12),

                _buildHeader(),

                const SizedBox(height: 12),

                _buildStats(),

                const SizedBox(height: 14),

                _buildMessageInput(),

                const SizedBox(height: 2),

                _buildCharacterCounter(),

                const SizedBox(height: 10),

                _buildGiftSelection(),

                const SizedBox(height: 20),

                _buildBottomActions(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ----------------------------------------------------------
  // HANDLE
  // ----------------------------------------------------------

  Widget _buildHandle() {
    return Center(
      child: Container(
        width: 38,
        height: 4,
        decoration: BoxDecoration(
          color: const Color(0xFFD7D2CF),
          borderRadius: BorderRadius.circular(20),
        ),
      ),
    );
  }

  // ----------------------------------------------------------
  // HEADER
  // ----------------------------------------------------------

  Widget _buildHeader() {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'COMPLIMENTING',
          style: TextStyle(
            fontSize: 10,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.8,
            color: Color(0xFF7E7976),
          ),
        ),

        SizedBox(height: 2),

        Text(
          'Prompt',
          style: TextStyle(
            fontSize: 19,
            fontWeight: FontWeight.w700,
            height: 1.1,
            color: Color(0xFF292625),
          ),
        ),
      ],
    );
  }

  // ----------------------------------------------------------
  // STATS
  // ----------------------------------------------------------

  Widget _buildStats() {
    return Row(
      children: [
        Expanded(
          child: _StatPill(
            icon: Icons.chat_bubble_outline_rounded,
            text: '3 comments',
          ),
        ),

        const SizedBox(width: 7),

        Expanded(
          child: _StatPill(
            emoji: '🌹',
            text: '2 roses',
          ),
        ),

        const SizedBox(width: 7),

        Expanded(
          child: _StatPill(
            icon: Icons.monetization_on_outlined,
            iconColor: const Color(0xFFE5B13D),
            text: '5,258 balance',
          ),
        ),
      ],
    );
  }

  // ----------------------------------------------------------
  // MESSAGE INPUT
  // ----------------------------------------------------------

  Widget _buildMessageInput() {
    return Container(
      height: 84,
      decoration: BoxDecoration(
        color: const Color(0xFFFDFBF9),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(
          color: const Color(0xFFE8E2DF),
          width: 1,
        ),
      ),
      child: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(
              13,
              10,
              70,
              8,
            ),
            child: TextField(
              controller: _controller,
              maxLength: _maxChars,
              maxLines: 3,
              minLines: 1,
              onChanged: (_) {
                setState(() {});
              },
              buildCounter: (
                  context, {
                    required currentLength,
                    required isFocused,
                    maxLength,
                  }) {
                return null;
              },
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w400,
                color: Color(0xFF393433),
              ),
              decoration: const InputDecoration(
                hintText: 'Write a sweet compliment...',
                hintStyle: TextStyle(
                  fontSize: 12,
                  color: Color(0xFF898481),
                ),
                border: InputBorder.none,
                isDense: true,
                contentPadding: EdgeInsets.zero,
              ),
            ),
          ),

          Positioned(
            right: 8,
            bottom: 7,
            child: _TryButton(
              onTap: _openComplimentIdeas,
            ),
          ),
        ],
      ),
    );
  }

  // ----------------------------------------------------------
  // CHARACTER COUNTER
  // ----------------------------------------------------------

  Widget _buildCharacterCounter() {
    return Align(
      alignment: Alignment.centerRight,
      child: Text(
        '${_controller.text.length}/$_maxChars',
        style: const TextStyle(
          fontSize: 9,
          color: Color(0xFF8A8582),
        ),
      ),
    );
  }

  // ----------------------------------------------------------
  // ROSE / GIFT
  // ----------------------------------------------------------

  Widget _buildGiftSelection() {
    return Row(
      children: [
        Expanded(
          child: _SelectionButton(
            selected: _roseSelected,
            onTap: () {
              setState(() {
                _roseSelected =!_roseSelected;
              });
            },
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  '🌹',
                  style: TextStyle(
                    fontSize: 13,
                  ),
                ),
                const SizedBox(width: 5),
                const Text(
                  'Rose',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(width: 5),
                if (_roseSelected)
                  const Icon(
                    Icons.check_circle,
                    size: 15,
                    color: Color(0xFFD8D6D4),
                  ),
              ],
            ),
          ),
        ),

        const SizedBox(width: 9),

        Expanded(
          child: _SelectionButton(
            selected: _giftSelected,
            onTap: () {
              setState(() {
                _giftSelected=!_giftSelected;
              });
            },
            child:  Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  '🎁',
                  style: TextStyle(
                    fontSize: 13,
                  ),
                ),
                SizedBox(width: 5),
                Text(
                  'Select Gift',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                if (_giftSelected)
                  const Icon(
                    Icons.check_circle,
                    size: 15,
                    color: Color(0xFFD8D6D4),
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  // ----------------------------------------------------------
  // BOTTOM ACTIONS
  // ----------------------------------------------------------

  Widget _buildBottomActions() {
    return Row(
      children: [
        Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: const Color(0xFFD79BAA),
              width: 1,
            ),
          ),
          child: const Icon(
            Icons.favorite_border_rounded,
            color: Color(0xFFD47E94),
            size: 21,
          ),
        ),

        const SizedBox(width: 9),

        Expanded(
          child: SizedBox(
            height: 50,
            child: ElevatedButton(
              onPressed: _canSend ? _sendCompliment : null,
              style: ElevatedButton.styleFrom(
                elevation: 0,
                backgroundColor: _canSend? Color(0xFFD34C68):Color(0xFFE7B8C3),
                foregroundColor: Colors.white,
                disabledForegroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(13),
                ),
                padding: EdgeInsets.zero,
              ),
              child: Text(
                _sent ? 'Sent 🎉' : 'Send Compliment',
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  // ----------------------------------------------------------
  // OPEN IDEAS
  // ----------------------------------------------------------

  Future<void> _openComplimentIdeas() async {
    final result = await Navigator.of(context).push<String>(
      MaterialPageRoute(
        builder: (_) => const ComplimentIdeasPage(),
      ),
    );

    if (!mounted || result == null) {
      return;
    }

    setState(() {
      _controller.text = result;
      _controller.selection = TextSelection.fromPosition(
        TextPosition(
          offset: _controller.text.length,
        ),
      );
    });
  }

  // ----------------------------------------------------------
  // SEND
  // ----------------------------------------------------------

  void _sendCompliment() {
    setState(() {
      _sent = true;
    });

    Future.delayed(
      const Duration(milliseconds: 600),
          () {
        if (!mounted) return;

        Navigator.of(context).pop();
      },
    );
  }
}

// ============================================================
// STAT PILL
// ============================================================

class _StatPill extends StatelessWidget {
  const _StatPill({
    this.icon,
    this.emoji,
    required this.text,
    this.iconColor,
  });

  final IconData? icon;
  final String? emoji;
  final String text;
  final Color? iconColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 30,
      padding: const EdgeInsets.symmetric(
        horizontal: 8,
      ),
      decoration: BoxDecoration(
        color: const Color(0xFFF7F3F1),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (emoji != null)
            Text(
              emoji!,
              style: const TextStyle(
                fontSize: 11,
              ),
            )
          else if (icon != null)
            Icon(
              icon,
              size: 13,
              color: iconColor ?? const Color(0xFF6F6966),
            ),

          const SizedBox(width: 4),

          Flexible(
            child: Text(
              text,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w600,
                color: Color(0xFF494441),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ============================================================
// TRY BUTTON
// ============================================================

class _TryButton extends StatelessWidget {
  const _TryButton({
    required this.onTap,
  });

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 27,
        padding: const EdgeInsets.symmetric(
          horizontal: 10,
        ),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
          border: Border.all(
            color: const Color(0xFFE6DDE0),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 3,
              offset: const Offset(0, 1),
            ),
          ],
        ),
        child: const Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              '💡',
              style: TextStyle(
                fontSize: 11,
              ),
            ),
            SizedBox(width: 4),
            Text(
              'Try',
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w600,
                color: Color(0xFF4D4745),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================================
// ROSE / GIFT SELECTION BUTTON
// ============================================================

class _SelectionButton extends StatelessWidget {
  const _SelectionButton({
    required this.selected,
    required this.onTap,
    required this.child,
  });

  final bool selected;
  final VoidCallback onTap;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 34,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: selected
                ? const Color(0xFFE0D9D6)
                : const Color(0xFFE9E4E1),
          ),
        ),
        alignment: Alignment.center,
        child: child,
      ),
    );
  }
}