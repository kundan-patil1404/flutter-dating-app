import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';

class ChatDetailPage extends StatelessWidget {
  const ChatDetailPage({
    super.key,
    required this.name,
  });

  final String name;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAF8F6),
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(context),
            _buildRelationshipProgress(),
            _buildActionTabs(),
            Expanded(
              child: _buildChatContent(),
            ),
            _buildMessageInput(),
          ],
        ),
      ),
    );
  }

  // ============================================================
  // HEADER
  // ============================================================

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        8,
        5,
        12,
        7,
      ),
      child: Row(
        children: [
          GestureDetector(
            onTap: () {
              Navigator.of(context).pop();
            },
            child: Container(
              width: 34,
              height: 34,
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.06),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              alignment: Alignment.center,
              child: const Icon(
                Icons.chevron_left_rounded,
                size: 23,
              ),
            ),
          ),

          const SizedBox(width: 8),

          // Profile photo
          Stack(
            clipBehavior: Clip.none,
            children: [
              ClipOval(
                child: Image.network(
                  'https://randomuser.me/api/portraits/women/12.jpg',
                  width: 40,
                  height: 40,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) {
                    return Container(
                      width: 40,
                      height: 40,
                      color: AppColors.primarySoft,
                      alignment: Alignment.center,
                      child: Text(
                        name.isNotEmpty ? name[0] : '?',
                        style: const TextStyle(
                          fontWeight: FontWeight.w700,
                          color: AppColors.primary,
                        ),
                      ),
                    );
                  },
                ),
              ),

              Positioned(
                right: 0,
                bottom: 0,
                child: Container(
                  width: 10,
                  height: 10,
                  decoration: BoxDecoration(
                    color: const Color(0xFF3AB979),
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: Colors.white,
                      width: 2,
                    ),
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(width: 8),

          // Name
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Flexible(
                      child: Text(
                        name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF292524),
                        ),
                      ),
                    ),

                    const SizedBox(width: 5),

                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 5,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFF272321),
                        borderRadius: BorderRadius.circular(5),
                      ),
                      child: const Text(
                        'PLATINUM',
                        style: TextStyle(
                          color: Color(0xFFE9C04E),
                          fontSize: 7,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 1),

                const Row(
                  children: [
                    Icon(
                      Icons.circle,
                      size: 7,
                      color: Color(0xFF3AB979),
                    ),
                    SizedBox(width: 4),
                    Text(
                      'Online',
                      style: TextStyle(
                        fontSize: 9,
                        color: Color(0xFF77716E),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Call
          _HeaderAction(
            icon: Icons.phone_outlined,
            onTap: () {},
          ),

          const SizedBox(width: 6),

          // Video
          _HeaderAction(
            icon: Icons.videocam_outlined,
            onTap: () {},
          ),

          const SizedBox(width: 2),

          IconButton(
            onPressed: () {},
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(
              minWidth: 28,
              minHeight: 32,
            ),
            icon: const Icon(
              Icons.more_vert_rounded,
              size: 21,
            ),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // RELATIONSHIP PROGRESS
  // ============================================================

  Widget _buildRelationshipProgress() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        12,
        0,
        12,
        7,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Text(
                'RELATIONSHIP PROGRESS',
                style: TextStyle(
                  fontSize: 9,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.6,
                  color: Color(0xFF817B78),
                ),
              ),

              const Spacer(),

              const Text(
                'LEVEL 5',
                style: TextStyle(
                  fontSize: 9,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFFD64D6A),
                ),
              ),
            ],
          ),

          const SizedBox(height: 5),

          ClipRRect(
            borderRadius: BorderRadius.circular(5),
            child: const LinearProgressIndicator(
              value: 0.62,
              minHeight: 5,
              backgroundColor: Color(0xFFE8E3E0),
              color: Color(0xFFD95570),
            ),
          ),

          const SizedBox(height: 5),

          const Row(
            children: [
              Icon(
                Icons.emoji_events_outlined,
                size: 12,
                color: Color(0xFFE1B24A),
              ),

              SizedBox(width: 4),

              Text(
                'Milestone Reached:',
                style: TextStyle(
                  fontSize: 9,
                  color: Color(0xFF77716E),
                ),
              ),

              SizedBox(width: 4),

              Text(
                'Premium Badge unlocked',
                style: TextStyle(
                  fontSize: 9,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFFD4556D),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ============================================================
  // ACTION TABS
  // ============================================================

  Widget _buildActionTabs() {
    return SizedBox(
      height: 40,
      child: ListView(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.symmetric(
          horizontal: 10,
          vertical: 4,
        ),
        children: [
          _ActionTab(
            label: '🎁 Gifts',
            count: '12',
            selected: true,
          ),

          const SizedBox(width: 7),

          _ActionTab(
            label: '💬 Compliments', selected: false,
          ),

          const SizedBox(width: 7),

          _ActionTab(
            label: '🎟 Date Invites', selected: false,
          ),
        ],
      ),
    );
  }

  // ============================================================
  // CHAT CONTENT
  // ============================================================

  Widget _buildChatContent() {
    return ListView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(
        10,
        5,
        10,
        14,
      ),
      children: [
        _buildMeetupCard(),

        const SizedBox(height: 13),

        _buildTodayDivider(),

        const SizedBox(height: 9),

        Center(
          child: Text(
            "You reacted to $name's About",
            style: const TextStyle(
              fontSize: 9,
              color: Color(0xFF97908D),
            ),
          ),
        ),

        const SizedBox(height: 11),

        _buildSentMessage(),

        const SizedBox(height: 10),

        _buildRoseCard(),
      ],
    );
  }

  // ============================================================
  // MEETUP CARD
  // ============================================================

  Widget _buildMeetupCard() {
    return Container(
      padding: const EdgeInsets.fromLTRB(
        12,
        10,
        12,
        12,
      ),
      decoration: BoxDecoration(
        color: const Color(0xFFFFFBFC),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: const Color(0xFFEEC8D2),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFD95270).withOpacity(0.08),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Privacy message
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                '🛡️',
                style: TextStyle(
                  fontSize: 11,
                ),
              ),

              const SizedBox(width: 4),

              const Expanded(
                child: Text(
                  'Meet at the venue - your exact location stays private.\nHave a great date!',
                  style: TextStyle(
                    fontSize: 9,
                    height: 1.35,
                    color: Color(0xFF77716F),
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 10),

          // Map
          _buildMap(),

          const SizedBox(height: 9),

          Row(
            children: [
              const Icon(
                Icons.location_on,
                size: 12,
                color: Color(0xFFD84E69),
              ),

              const SizedBox(width: 4),

              const Text(
                'Blue Tokai',
                style: TextStyle(
                  fontSize: 9,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF45403E),
                ),
              ),
            ],
          ),

          const SizedBox(height: 10),

          // Buttons
          Row(
            children: [
              Expanded(
                child: SizedBox(
                  height: 36,
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      elevation: 0,
                      backgroundColor: const Color(0xFFD84F6B),
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      padding: EdgeInsets.zero,
                    ),
                    child: const Text(
                      'Add to calendar',
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(width: 8),

              Expanded(
                child: SizedBox(
                  height: 36,
                  child: OutlinedButton(
                    onPressed: () {},
                    style: OutlinedButton.styleFrom(
                      foregroundColor: const Color(0xFF4B4644),
                      side: const BorderSide(
                        color: Color(0xFFE4DEDB),
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      padding: EdgeInsets.zero,
                    ),
                    child: const Text(
                      'Get directions',
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ============================================================
  // MAP
  // ============================================================

  Widget _buildMap() {
    return Container(
      height: 82,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: const Color(0xFFE5DDDA),
        ),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFFF9F7F5),
            Color(0xFFF3EFEA),
          ],
        ),
      ),
      child: Stack(
        children: [
          // Decorative roads
          Positioned(
            left: -15,
            top: 37,
            child: Transform.rotate(
              angle: -0.2,
              child: Container(
                width: 370,
                height: 10,
                color: Colors.white.withOpacity(0.8),
              ),
            ),
          ),

          Positioned(
            left: 70,
            top: -20,
            child: Transform.rotate(
              angle: 0.8,
              child: Container(
                width: 10,
                height: 150,
                color: Colors.white.withOpacity(0.75),
              ),
            ),
          ),

          Positioned(
            left: 130,
            top: 15,
            child: Transform.rotate(
              angle: -0.55,
              child: Container(
                width: 170,
                height: 7,
                color: const Color(0xFFEAE3DF),
              ),
            ),
          ),

          // Pin
          const Center(
            child: Icon(
              Icons.location_on,
              color: Color(0xFFD94F6B),
              size: 34,
            ),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // TODAY
  // ============================================================

  Widget _buildTodayDivider() {
    return Center(
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: 11,
          vertical: 4,
        ),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
        ),
        child: const Text(
          'TODAY',
          style: TextStyle(
            fontSize: 8,
            fontWeight: FontWeight.w700,
            color: Color(0xFF8C8582),
          ),
        ),
      ),
    );
  }

  // ============================================================
  // SENT MESSAGE
  // ============================================================

  Widget _buildSentMessage() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Flexible(
          child: Container(
            constraints: const BoxConstraints(
              maxWidth: 238,
            ),
            padding: const EdgeInsets.fromLTRB(
              13,
              12,
              12,
              9,
            ),
            decoration: BoxDecoration(
              color: const Color(0xFFE95573),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(17),
                topRight: Radius.circular(17),
                bottomLeft: Radius.circular(17),
                bottomRight: Radius.circular(5),
              ),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFFD84F6B).withOpacity(0.10),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                const Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    "If you're as fun in person as your\nprofile, I'm in.",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      height: 1.35,
                    ),
                  ),
                ),

                const SizedBox(height: 6),

                const Text(
                  '1:04 PM ✓✓',
                  style: TextStyle(
                    color: Color(0xFFFBE2E7),
                    fontSize: 8,
                  ),
                ),
              ],
            ),
          ),
        ),

        const SizedBox(width: 7),

        // Small profile image
        ClipOval(
          child: Image.network(
            'https://randomuser.me/api/portraits/men/32.jpg',
            width: 26,
            height: 26,
            fit: BoxFit.cover,
            errorBuilder: (_, __, ___) {
              return Container(
                width: 26,
                height: 26,
                color: AppColors.primarySoft,
              );
            },
          ),
        ),
      ],
    );
  }

  // ============================================================
  // ROSE CARD
  // ============================================================

  Widget _buildRoseCard() {
    return Container(
      margin: const EdgeInsets.only(
        left: 28,
      ),
      padding: const EdgeInsets.fromLTRB(
        12,
        10,
        12,
        10,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(
          color: const Color(0xFFECE6E3),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.045),
            blurRadius: 9,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: const Color(0xFFFFF0F2),
              borderRadius: BorderRadius.circular(11),
            ),
            alignment: Alignment.center,
            child: const Text(
              '🌹',
              style: TextStyle(
                fontSize: 22,
              ),
            ),
          ),

          const SizedBox(width: 9),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Rose',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF383230),
                  ),
                ),

                const SizedBox(height: 2),

                Row(
                  children: const [
                    Text(
                      '🪙',
                      style: TextStyle(
                        fontSize: 10,
                      ),
                    ),
                    SizedBox(width: 3),
                    Text(
                      '10 coins',
                      style: TextStyle(
                        fontSize: 10,
                        color: Color(0xFFE2AD31),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 5),

                const Text(
                  '"A little something to brighten your day 🌹"',
                  style: TextStyle(
                    fontSize: 9,
                    fontStyle: FontStyle.italic,
                    color: Color(0xFF8A8380),
                  ),
                ),
              ],
            ),
          ),

          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 8,
              vertical: 4,
            ),
            decoration: BoxDecoration(
              color: const Color(0xFFFFF0F3),
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Text(
              'SENT',
              style: TextStyle(
                fontSize: 8,
                fontWeight: FontWeight.w700,
                color: Color(0xFFD85870),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // MESSAGE INPUT
  // ============================================================

  Widget _buildMessageInput() {
    return Container(
      padding: const EdgeInsets.fromLTRB(
        9,
        7,
        9,
        10,
      ),
      decoration: BoxDecoration(
        color: const Color(0xFFFAF8F6),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.035),
            blurRadius: 8,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: Row(
        children: [
          _InputIcon(
            icon: Icons.add_rounded,
            onTap: () {},
          ),

          const SizedBox(width: 7),

          _InputIcon(
            icon: Icons.image_outlined,
            onTap: () {},
          ),

          const SizedBox(width: 8),

          Expanded(
            child: Container(
              height: 38,
              padding: const EdgeInsets.symmetric(
                horizontal: 14,
              ),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: const Color(0xFFE7E1DE),
                ),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      style: const TextStyle(
                        fontSize: 11,
                      ),
                      decoration: InputDecoration(
                        hintText: 'Message $name...',
                        hintStyle: const TextStyle(
                          fontSize: 11,
                          color: Color(0xFF9B9592),
                        ),
                        border: InputBorder.none,
                        isDense: true,
                        contentPadding: EdgeInsets.zero,
                      ),
                    ),
                  ),

                  const Icon(
                    Icons.mic_none_rounded,
                    size: 17,
                    color: Color(0xFF817A77),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(width: 7),

          Container(
            width: 40,
            height: 40,
            decoration: const BoxDecoration(
              color: Color(0xFFD94F6B),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.send_rounded,
              color: Colors.white,
              size: 18,
            ),
          ),
        ],
      ),
    );
  }
}

// ============================================================
// HEADER ACTION
// ============================================================

class _HeaderAction extends StatelessWidget {
  const _HeaderAction({
    required this.icon,
    required this.onTap,
  });

  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 32,
        height: 32,
        decoration: const BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
        ),
        alignment: Alignment.center,
        child: Icon(
          icon,
          size: 18,
          color: Color(0xFF665F5C),
        ),
      ),
    );
  }
}

// ============================================================
// ACTION TAB
// ============================================================

class _ActionTab extends StatelessWidget {
  const _ActionTab({
    required this.label,
    this.count,
    required this.selected,
  });

  final String label;
  final String? count;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 31,
      padding: const EdgeInsets.symmetric(
        horizontal: 13,
      ),
      decoration: BoxDecoration(
        color: selected
            ? const Color(0xFFD94F6B)
            : Colors.white,
        borderRadius: BorderRadius.circular(17),
        border: Border.all(
          color: selected
              ? const Color(0xFFD94F6B)
              : const Color(0xFFE7E1DE),
        ),
      ),
      alignment: Alignment.center,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            label,
            style: TextStyle(
              color: selected
                  ? Colors.white
                  : const Color(0xFF55504D),
              fontSize: 10,
              fontWeight: FontWeight.w600,
            ),
          ),

          if (count != null) ...[
            const SizedBox(width: 5),
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 5,
                vertical: 2,
              ),
              decoration: BoxDecoration(
                color: selected
                    ? Colors.white.withOpacity(0.18)
                    : const Color(0xFFF7E8EC),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                count!,
                style: TextStyle(
                  fontSize: 8,
                  fontWeight: FontWeight.w700,
                  color: selected
                      ? Colors.white
                      : const Color(0xFFD4506A),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

// ============================================================
// INPUT ICON
// ============================================================

class _InputIcon extends StatelessWidget {
  const _InputIcon({
    required this.icon,
    required this.onTap,
  });

  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 34,
        height: 34,
        decoration: const BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
        ),
        alignment: Alignment.center,
        child: Icon(
          icon,
          size: 18,
          color: Color(0xFF77716E),
        ),
      ),
    );
  }
}