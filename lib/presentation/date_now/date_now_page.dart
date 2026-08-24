import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';

class DateNowPage extends StatefulWidget {
  const DateNowPage({super.key});

  @override
  State<DateNowPage> createState() => _DateNowPageState();
}

class _DateNowPageState extends State<DateNowPage> {
  int _tabIndex = 0;

  static const List<String> _tabs = [
    'Today',
    'Tomorrow',
    'Weekend',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAF8F6),
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),

            _buildDateTabs(),

            const SizedBox(height: 10),

            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 17,
                ),
                child: _buildEventCard(),
              ),
            ),

            const SizedBox(height: 9),

            _buildBottomActions(),

            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }

  // ============================================================
  // HEADER
  // ============================================================

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        18,
        7,
        16,
        0,
      ),
      child: Row(
        children: [
          RichText(
            text: const TextSpan(
              children: [
                TextSpan(
                  text: 'Date ',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF292524),
                  ),
                ),
                TextSpan(
                  text: 'Now',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFFD94F6B),
                  ),
                ),
              ],
            ),
          ),

          const Spacer(),

          GestureDetector(
            onTap: () {},
            child: Container(
              height: 36,
              padding: const EdgeInsets.symmetric(
                horizontal: 11,
              ),
              decoration: BoxDecoration(
                color: const Color(0xFFD94F6B),
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFFD94F6B)
                        .withOpacity(0.25),
                    blurRadius: 8,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.calendar_today_outlined,
                    color: Colors.white,
                    size: 14,
                  ),

                  const SizedBox(width: 5),

                  const Text(
                    'My Plans',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  const SizedBox(width: 5),

                  Container(
                    width: 19,
                    height: 19,
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                    alignment: Alignment.center,
                    child: const Text(
                      '2',
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFFD94F6B),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // DATE TABS
  // ============================================================

  Widget _buildDateTabs() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        18,
        11,
        18,
        0,
      ),
      child: Row(
        children: [
          for (int i = 0; i < _tabs.length; i++) ...[
            Expanded(
              child: GestureDetector(
                onTap: () {
                  setState(() {
                    _tabIndex = i;
                  });
                },
                child: AnimatedContainer(
                  duration: const Duration(
                    milliseconds: 180,
                  ),
                  height: 37,
                  decoration: BoxDecoration(
                    color: _tabIndex == i
                        ? const Color(0xFFFFF4F6)
                        : Colors.white,
                    borderRadius: BorderRadius.circular(13),
                    border: Border.all(
                      color: _tabIndex == i
                          ? const Color(0xFFD94F6B)
                          : const Color(0xFFE5DFDC),
                    ),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    _tabs[i],
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: _tabIndex == i
                          ? const Color(0xFFB7445C)
                          : const Color(0xFF5B5552),
                    ),
                  ),
                ),
              ),
            ),

            if (i != _tabs.length - 1)
              const SizedBox(width: 8),
          ],
        ],
      ),
    );
  }

  // ============================================================
  // EVENT CARD
  // ============================================================

  Widget _buildEventCard() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(21),
      child: Stack(
        fit: StackFit.expand,
        children: [
          // ------------------------------------------------------
          // VENUE IMAGE
          // ------------------------------------------------------

          Image.network(
            'https://images.unsplash.com/photo-1514933651103-005eec06c04b?auto=format&fit=crop&w=900&q=85',
            fit: BoxFit.cover,
            errorBuilder: (_, __, ___) {
              return Container(
                color: const Color(0xFF423630),
                child: const Center(
                  child: Icon(
                    Icons.restaurant_rounded,
                    color: Colors.white24,
                    size: 70,
                  ),
                ),
              );
            },
          ),

          // ------------------------------------------------------
          // DARK GRADIENT
          // ------------------------------------------------------

          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  stops: const [
                    0.0,
                    0.42,
                    0.72,
                    1.0,
                  ],
                  colors: [
                    Colors.black.withOpacity(0.12),
                    Colors.transparent,
                    Colors.black.withOpacity(0.48),
                    Colors.black.withOpacity(0.88),
                  ],
                ),
              ),
            ),
          ),

          // ------------------------------------------------------
          // LIVE LOCATION
          // ------------------------------------------------------

          Positioned(
            top: 13,
            left: 13,
            child: _topPill(
              icon: Icons.circle,
              iconColor: const Color(0xFF42D58A),
              text: 'Live · Olive Bar, Mahalaxmi',
            ),
          ),

          // ------------------------------------------------------
          // DISTANCE
          // ------------------------------------------------------

          Positioned(
            top: 49,
            left: 13,
            child: _topPill(
              icon: Icons.location_on_rounded,
              iconColor: const Color(0xFFE25C70),
              text: '3.4 km away',
            ),
          ),

          // ------------------------------------------------------
          // FLAG
          // ------------------------------------------------------

          Positioned(
            right: 12,
            bottom: 108,
            child: Container(
              width: 34,
              height: 34,
              decoration: BoxDecoration(
                color: Colors.black.withOpacity(0.28),
                shape: BoxShape.circle,
                border: Border.all(
                  color: Colors.white.withOpacity(0.12),
                ),
              ),
              child: const Icon(
                Icons.flag_outlined,
                color: Color(0xFFD95A70),
                size: 17,
              ),
            ),
          ),

          // ------------------------------------------------------
          // CARD CONTENT
          // ------------------------------------------------------

          Positioned(
            left: 14,
            right: 14,
            bottom: 12,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Date / time / type
                Row(
                  children: [
                    _infoPill(
                      icon: Icons.calendar_today_outlined,
                      text: 'TODAY',
                      pink: true,
                    ),

                    const SizedBox(width: 7),

                    _infoPill(
                      icon: Icons.access_time_rounded,
                      text: '8:30 PM',
                    ),

                    const SizedBox(width: 7),

                    _infoPill(
                      icon: Icons.restaurant_outlined,
                      text: 'Dinner',
                    ),
                  ],
                ),

                const SizedBox(height: 9),

                const Text(
                  'Pasta & Honest Chats',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 19,
                    fontWeight: FontWeight.w700,
                    height: 1.05,
                  ),
                ),

                const SizedBox(height: 3),

                const Text(
                  'Foodie looking for a dinner buddy 🍝',
                  style: TextStyle(
                    color: Color(0xFFE6E1DF),
                    fontSize: 11,
                    fontWeight: FontWeight.w400,
                  ),
                ),

                const SizedBox(height: 9),

                // Match info
                Row(
                  children: [
                    _darkPill('💜 88% match'),
                    const SizedBox(width: 6),
                    _darkPill('👥 Just 1'),
                    const SizedBox(width: 6),
                    _darkPill("💰 I'll pay"),
                  ],
                ),

                const SizedBox(height: 10),

                // Profile
                _buildProfileCard(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // PROFILE CARD
  // ============================================================

  Widget _buildProfileCard() {
    return Container(
      height: 59,
      padding: const EdgeInsets.symmetric(
        horizontal: 9,
        vertical: 7,
      ),
      decoration: BoxDecoration(
        color: const Color(0xFF211D25).withOpacity(0.72),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: Colors.white.withOpacity(0.18),
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 43,
            height: 43,
            padding: const EdgeInsets.all(2),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: const Color(0xFFD85A73),
                width: 1.5,
              ),
            ),
            child: ClipOval(
              child: Image.network(
                'https://randomuser.me/api/portraits/women/44.jpg',
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) {
                  return Container(
                    color: AppColors.primarySoft,
                    alignment: Alignment.center,
                    child: const Icon(
                      Icons.person,
                      color: Colors.white,
                    ),
                  );
                },
              ),
            ),
          ),

          const SizedBox(width: 9),

          const Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment:
              CrossAxisAlignment.start,
              children: [
                Text(
                  'Ananya, 25 ✓',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                  ),
                ),

                SizedBox(height: 2),

                Text(
                  'she/her · Foodie',
                  style: TextStyle(
                    color: Color(0xFFBEB8BA),
                    fontSize: 9,
                  ),
                ),
              ],
            ),
          ),

          const Text(
            'Profile →',
            style: TextStyle(
              color: Color(0xFFE9A5B4),
              fontSize: 11,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // TOP PILL
  // ============================================================

  Widget _topPill({
    required IconData icon,
    required Color iconColor,
    required String text,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 9,
        vertical: 6,
      ),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.52),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            size: 8,
            color: iconColor,
          ),

          const SizedBox(width: 4),

          Text(
            text,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 9,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // INFO PILL
  // ============================================================

  Widget _infoPill({
    required IconData icon,
    required String text,
    bool pink = false,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 9,
        vertical: 5,
      ),
      decoration: BoxDecoration(
        color: pink
            ? const Color(0xFFE65370)
            : Colors.black.withOpacity(0.52),
        borderRadius: BorderRadius.circular(13),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            size: 10,
            color: Colors.white,
          ),

          const SizedBox(width: 4),

          Text(
            text,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 9,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // DARK PILL
  // ============================================================

  Widget _darkPill(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 8,
        vertical: 5,
      ),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.48),
        borderRadius: BorderRadius.circular(13),
      ),
      child: Text(
        text,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 8.5,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  // ============================================================
  // BOTTOM ACTIONS
  // ============================================================

  Widget _buildBottomActions() {
    return Container(
      padding: const EdgeInsets.fromLTRB(
        23,
        4,
        17,
        0,
      ),
      child: Row(
        children: [
          Expanded(
            flex: 1,
            child: SizedBox(
              height: 47,
              child: OutlinedButton.icon(
                onPressed: () {},
                icon: const Icon(
                  Icons.close_rounded,
                  size: 17,
                ),
                label: const Text(
                  'Skip',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                style: OutlinedButton.styleFrom(
                  foregroundColor: const Color(0xFFD3546B),
                  backgroundColor: Colors.white,
                  side: const BorderSide(
                    color: Color(0xFFE6DFDC),
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
              ),
            ),
          ),

          const SizedBox(width: 12),

          Expanded(
            flex: 2,
            child: SizedBox(
              height: 47,
              child: ElevatedButton.icon(
                onPressed: () {},
                icon: const Icon(
                  Icons.calendar_today_outlined,
                  size: 16,
                ),
                label: const Text(
                  'Request Date',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  elevation: 0,
                  backgroundColor: const Color(0xFFD94F6B),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}