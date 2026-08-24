import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';

class _NotificationItem {
  const _NotificationItem({
    required this.name,
    required this.action,
    required this.detail,
    required this.time,
    required this.imageUrl,
    this.ctaLabel,
    this.badge,
    this.unread = false,
    this.isDate = false,
    this.dateDetail,
  });

  final String name;
  final String action;
  final String detail;
  final String time;
  final String imageUrl;
  final String? ctaLabel;
  final String? badge;
  final bool unread;
  final bool isDate;
  final String? dateDetail;
}

class NotificationsPage extends StatefulWidget {
  const NotificationsPage({
    super.key,
  });

  @override
  State<NotificationsPage> createState() =>
      _NotificationsPageState();
}

class _NotificationsPageState
    extends State<NotificationsPage> {
  int _filterIndex = 0;

  static const List<String> _filters = [
    'All',
    'Likes & roses',
    'Matches',
    'Gifts',
    'Dates',
  ];

  static const List<_NotificationItem> _items = [
    _NotificationItem(
      name: 'Dev, 27',
      action: 'sent you a Rose',
      detail:
      'Your trekking photos sold me — let\'s swap trail stories.',
      time: '12 min ago',
      imageUrl:
      'https://randomuser.me/api/portraits/men/52.jpg',
      ctaLabel: 'View profile',
      badge: '🌹',
      unread: true,
    ),

    _NotificationItem(
      name: 'Arjun, 28',
      action: 'complimented your About',
      detail:
      'Equally driven and equally curious — that line got me.',
      time: '3h ago',
      imageUrl:
      'https://randomuser.me/api/portraits/men/32.jpg',
      badge: '💬',
    ),

    _NotificationItem(
      name: 'Aanya, 25',
      action: 'it\'s a match with',
      detail:
      'You both liked each other. Say hello before the spark fades.',
      time: '40 min ago',
      imageUrl:
      'https://randomuser.me/api/portraits/women/12.jpg',
      ctaLabel: 'Send a message',
      badge: '✓',
      unread: true,
    ),

    _NotificationItem(
      name: 'Elena, 23',
      action: 'sent you a message',
      detail:
      'Haha okay that café pick was elite. When are you free?',
      time: '1h ago',
      imageUrl:
      'https://randomuser.me/api/portraits/women/45.jpg',
      badge: '💬',
      unread: true,
    ),

    _NotificationItem(
      name: 'Kabir',
      action: 'approved your date request',
      detail: 'Coffee at Blue Tokai · Today, 7:00 PM',
      dateDetail: 'Koregaon Park',
      time: '2h ago',
      imageUrl:
      'https://randomuser.me/api/portraits/men/61.jpg',
      ctaLabel: 'Open chat',
      unread: true,
      isDate: true,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAF8F6),
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),

            const SizedBox(height: 8),

            _buildFilters(),

            const SizedBox(height: 11),

            _buildToday(),

            const SizedBox(height: 3),

            Expanded(
              child: _buildNotifications(),
            ),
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
        9,
        7,
        13,
        0,
      ),
      child: Row(
        children: [
          GestureDetector(
            onTap: () {
              Navigator.of(context).pop();
            },
            child: Container(
              width: 35,
              height: 35,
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
                color: Color(0xFF514B49),
              ),
            ),
          ),

          const SizedBox(width: 9),

          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Notifications',
                  style: TextStyle(
                    fontSize: 21,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF292625),
                    height: 1.1,
                  ),
                ),

                SizedBox(height: 2),

                Text(
                  '9 new updates',
                  style: TextStyle(
                    fontSize: 9,
                    color: Color(0xFF817A77),
                  ),
                ),
              ],
            ),
          ),

          GestureDetector(
            onTap: _markAllRead,
            child: const Text(
              'Mark all read',
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w600,
                color: Color(0xFFC95A70),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // FILTERS
  // ============================================================

  Widget _buildFilters() {
    return SizedBox(
      height: 38,
      child: ListView.separated(
        physics: const BouncingScrollPhysics(),
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(
          horizontal: 15,
        ),
        itemCount: _filters.length,
        separatorBuilder: (_, __) {
          return const SizedBox(width: 7);
        },
        itemBuilder: (context, index) {
          final selected = index == _filterIndex;

          return GestureDetector(
            onTap: () {
              setState(() {
                _filterIndex = index;
              });
            },
            child: AnimatedContainer(
              duration: const Duration(
                milliseconds: 180,
              ),
              height: 29,
              padding: const EdgeInsets.symmetric(
                horizontal: 13,
              ),
              decoration: BoxDecoration(
                color: selected
                    ? const Color(0xFF292625)
                    : Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: selected
                      ? const Color(0xFF292625)
                      : const Color(0xFFE7E2DF),
                ),
              ),
              alignment: Alignment.center,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    _filters[index],
                    style: TextStyle(
                      fontSize: 9,
                      fontWeight: FontWeight.w600,
                      color: selected
                          ? Colors.white
                          : const Color(0xFF55504D),
                    ),
                  ),

                  if (index == 0) ...[
                    const SizedBox(width: 5),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 4,
                        vertical: 1,
                      ),
                      decoration: BoxDecoration(
                        color: selected
                            ? const Color(0xFF5A5654)
                            : const Color(0xFFF0ECEA),
                        borderRadius:
                        BorderRadius.circular(7),
                      ),
                      child: Text(
                        '56',
                        style: TextStyle(
                          fontSize: 7,
                          fontWeight: FontWeight.w700,
                          color: selected
                              ? Colors.white
                              : const Color(0xFF69625F),
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  // ============================================================
  // TODAY
  // ============================================================

  Widget _buildToday() {
    return const Align(
      alignment: Alignment.centerLeft,
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: 16,
        ),
        child: Text(
          'TODAY',
          style: TextStyle(
            fontSize: 9,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.8,
            color: Color(0xFF8B8582),
          ),
        ),
      ),
    );
  }

  // ============================================================
  // NOTIFICATIONS LIST
  // ============================================================

  Widget _buildNotifications() {
    return ListView.separated(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(
        14,
        8,
        14,
        20,
      ),
      itemCount: _items.length,
      separatorBuilder: (_, __) {
        return const SizedBox(height: 9);
      },
      itemBuilder: (context, index) {
        return _NotificationCard(
          item: _items[index],
          onCtaTap: () {
            _handleAction(_items[index]);
          },
        );
      },
    );
  }

  // ============================================================
  // ACTIONS
  // ============================================================

  void _markAllRead() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('All notifications marked as read'),
        duration: Duration(seconds: 1),
      ),
    );
  }

  void _handleAction(_NotificationItem item) {
    // Navigation/action can be connected later.
  }
}

// ============================================================
// NOTIFICATION CARD
// ============================================================

class _NotificationCard extends StatelessWidget {
  const _NotificationCard({
    required this.item,
    required this.onCtaTap,
  });

  final _NotificationItem item;
  final VoidCallback onCtaTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(
        11,
        11,
        11,
        11,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: const Color(0xFFEDE8E5),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.045),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildAvatar(),

          const SizedBox(width: 10),

          Expanded(
            child: _buildContent(),
          ),

          if (item.unread)
            Padding(
              padding: const EdgeInsets.only(
                top: 3,
                left: 4,
              ),
              child: Container(
                width: 7,
                height: 7,
                decoration: const BoxDecoration(
                  color: Color(0xFFD95570),
                  shape: BoxShape.circle,
                ),
              ),
            ),
        ],
      ),
    );
  }

  // ============================================================
  // AVATAR
  // ============================================================

  Widget _buildAvatar() {
    if (item.isDate) {
      return Container(
        width: 46,
        height: 46,
        decoration: BoxDecoration(
          color: const Color(0xFFFFF0E7),
          borderRadius: BorderRadius.circular(12),
        ),
        alignment: Alignment.center,
        child: const Icon(
          Icons.calendar_month_outlined,
          size: 22,
          color: Color(0xFFE48B4D),
        ),
      );
    }

    return Stack(
      clipBehavior: Clip.none,
      children: [
        ClipOval(
          child: Image.network(
            item.imageUrl,
            width: 46,
            height: 46,
            fit: BoxFit.cover,
            errorBuilder: (_, __, ___) {
              return Container(
                width: 46,
                height: 46,
                color: AppColors.primarySoft,
                alignment: Alignment.center,
                child: Text(
                  item.name[0],
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: AppColors.primary,
                  ),
                ),
              );
            },
          ),
        ),

        if (item.badge != null)
          Positioned(
            right: -3,
            bottom: -2,
            child: Container(
              width: 17,
              height: 17,
              decoration: BoxDecoration(
                color: _badgeColor(),
                shape: BoxShape.circle,
                border: Border.all(
                  color: Colors.white,
                  width: 2,
                ),
              ),
              alignment: Alignment.center,
              child: Text(
                item.badge!,
                style: const TextStyle(
                  fontSize: 8,
                ),
              ),
            ),
          ),
      ],
    );
  }

  Color _badgeColor() {
    if (item.badge == '✓') {
      return const Color(0xFF31A66D);
    }

    if (item.badge == '🌹') {
      return const Color(0xFFE34F6D);
    }

    return const Color(0xFFE8A63E);
  }

  // ============================================================
  // CONTENT
  // ============================================================

  Widget _buildContent() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildTitle(),

        const SizedBox(height: 3),

        _buildDetail(),

        if (item.dateDetail != null) ...[
          const SizedBox(height: 2),
          Text(
            item.dateDetail!,
            style: const TextStyle(
              fontSize: 9,
              color: Color(0xFF77716E),
            ),
          ),
        ],

        const SizedBox(height: 4),

        Text(
          item.time,
          style: const TextStyle(
            fontSize: 9,
            color: Color(0xFF918B88),
          ),
        ),

        if (item.ctaLabel != null) ...[
          const SizedBox(height: 7),
          _buildCta(),
        ],
      ],
    );
  }

  // ============================================================
  // TITLE
  // ============================================================

  Widget _buildTitle() {
    return Text.rich(
      TextSpan(
        children: [
          TextSpan(
            text: '${item.name} ',
            style: const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              color: Color(0xFF302B29),
            ),
          ),
          TextSpan(
            text: item.action,
            style: const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w400,
              color: Color(0xFF484240),
            ),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // DETAIL
  // ============================================================

  Widget _buildDetail() {
    return Text(
      '"${item.detail}"',
      maxLines: 2,
      overflow: TextOverflow.ellipsis,
      style: const TextStyle(
        fontSize: 9.5,
        height: 1.35,
        color: Color(0xFF716B68),
        fontStyle: FontStyle.italic,
      ),
    );
  }

  // ============================================================
  // CTA
  // ============================================================

  Widget _buildCta() {
    return SizedBox(
      height: 27,
      child: ElevatedButton(
        onPressed: onCtaTap,
        style: ElevatedButton.styleFrom(
          elevation: 0,
          backgroundColor: const Color(0xFFD95570),
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(
            horizontal: 14,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
        ),
        child: Text(
          item.ctaLabel!,
          style: const TextStyle(
            fontSize: 9,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}