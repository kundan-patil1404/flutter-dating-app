import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import 'chat_detail_page.dart';

class ChatListPage extends StatefulWidget {
  const ChatListPage({super.key});

  @override
  State<ChatListPage> createState() => _ChatListPageState();
}

// ============================================================
// MODELS
// ============================================================

class _NewMatch {
  const _NewMatch({
    required this.name,
    required this.imageUrl,
    this.badge,
  });

  final String name;
  final String imageUrl;
  final String? badge;
}

class _ConversationPreview {
  const _ConversationPreview({
    required this.name,
    required this.age,
    required this.matchPercent,
    required this.message,
    required this.time,
    required this.progress,
    required this.progressLabel,
    required this.imageUrl,
    this.typing = false,
    this.unread = 0,
    this.online = true,
  });

  final String name;
  final int age;
  final int matchPercent;
  final String message;
  final String time;
  final double progress;
  final String progressLabel;
  final String imageUrl;
  final bool typing;
  final int unread;
  final bool online;
}

// ============================================================
// PAGE
// ============================================================

class _ChatListPageState extends State<ChatListPage> {
  int _filterIndex = 0;

  static const List<String> _filters = [
    'All',
    'Unread',
    'Online',
    'Nearby',
    'Date Now',
  ];

  // ----------------------------------------------------------
  // NEW MATCHES
  // ----------------------------------------------------------

  static const List<_NewMatch> _newMatches = [
    _NewMatch(
      name: 'Sarah',
      imageUrl:
      'https://randomuser.me/api/portraits/women/44.jpg',
      badge: 'NEW',
    ),
    _NewMatch(
      name: 'Ariya',
      imageUrl:
      'https://randomuser.me/api/portraits/women/65.jpg',
      badge: '🌹',
    ),
    _NewMatch(
      name: 'Liam',
      imageUrl:
      'https://randomuser.me/api/portraits/men/32.jpg',
    ),
    _NewMatch(
      name: 'Chloe',
      imageUrl:
      'https://randomuser.me/api/portraits/women/68.jpg',
      badge: '💬',
    ),
    _NewMatch(
      name: 'Dev',
      imageUrl:
      'https://randomuser.me/api/portraits/men/52.jpg',
    ),
  ];

  // ----------------------------------------------------------
  // CONVERSATIONS
  // ----------------------------------------------------------

  static const List<_ConversationPreview> _conversations = [
    _ConversationPreview(
      name: 'Aanya',
      age: 25,
      matchPercent: 92,
      message: "Can't wait to see you tonight at the…",
      time: '2m',
      progress: 0.80,
      progressLabel: '🎁 Gift unlocked!',
      unread: 2,
      imageUrl:
      'https://randomuser.me/api/portraits/women/12.jpg',
    ),
    _ConversationPreview(
      name: 'Jordan',
      age: 27,
      matchPercent: 88,
      message: 'Typing...',
      time: 'Now',
      progress: 0.72,
      progressLabel: '18/25 for Premium Rose 🌹',
      typing: true,
      imageUrl:
      'https://randomuser.me/api/portraits/men/75.jpg',
    ),
    _ConversationPreview(
      name: 'Marcus',
      age: 29,
      matchPercent: 75,
      message: 'That sounds like an amazing hobby! Ho...',
      time: '1h',
      progress: 0.20,
      progressLabel: '5/25 · Deadline 14h ⏱',
      imageUrl:
      'https://randomuser.me/api/portraits/men/46.jpg',
    ),
    _ConversationPreview(
      name: 'Elena',
      age: 23,
      matchPercent: 95,
      message: "You: Hey! I'm heading over now.",
      time: '3h',
      progress: 0.88,
      progressLabel: '22/25 for Silver Ring 💍',
      imageUrl:
      'https://randomuser.me/api/portraits/women/45.jpg',
    ),
    _ConversationPreview(
      name: 'Rohan',
      age: 26,
      matchPercent: 81,
      message: 'Sounds like a plan, see you then!',
      time: 'Yesterday',
      progress: 0.40,
      progressLabel: '10/25',
      imageUrl:
      'https://randomuser.me/api/portraits/men/61.jpg',
    ),
  ];

  // ==========================================================
  // BUILD
  // ==========================================================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAF8F6),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildTopBar(),

            _buildSearchBar(),

            _buildNewMatchesHeader(),

            _buildNewMatches(),

            const SizedBox(height: 8),

            _buildFilters(),

            const SizedBox(height: 6),

            Expanded(
              child: _buildConversationList(),
            ),
          ],
        ),
      ),
    );
  }

  // ==========================================================
  // TOP BAR
  // ==========================================================

  Widget _buildTopBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        16,
        8,
        16,
        0,
      ),
      child: Row(
        children: [
          const Text(
            'Messages',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w700,
              color: Color(0xFF242120),
              height: 1,
            ),
          ),

          const Spacer(),

          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.06),
                  blurRadius: 10,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: const Icon(
              Icons.settings_outlined,
              size: 19,
              color: Color(0xFF35302E),
            ),
          ),
        ],
      ),
    );
  }

  // ==========================================================
  // SEARCH
  // ==========================================================

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        16,
        14,
        16,
        0,
      ),
      child: Container(
        height: 38,
        padding: const EdgeInsets.symmetric(
          horizontal: 12,
        ),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(13),
          border: Border.all(
            color: const Color(0xFFEDE8E5),
          ),
        ),
        child: const Row(
          children: [
            Icon(
              Icons.search_rounded,
              size: 18,
              color: Color(0xFF8C8784),
            ),

            SizedBox(width: 7),

            Expanded(
              child: TextField(
                style: TextStyle(
                  fontSize: 12,
                ),
                decoration: InputDecoration(
                  hintText: 'Search matches or messages',
                  hintStyle: TextStyle(
                    color: Color(0xFF96918F),
                    fontSize: 12,
                  ),
                  border: InputBorder.none,
                  isDense: true,
                  contentPadding: EdgeInsets.zero,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ==========================================================
  // NEW MATCH HEADER
  // ==========================================================

  Widget _buildNewMatchesHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        16,
        17,
        16,
        7,
      ),
      child: Row(
        children: [
          const Text(
            'NEW MATCHES',
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.8,
              color: AppColors.primary,
            ),
          ),

          const Spacer(),

          GestureDetector(
            onTap: () {},
            child: const Text(
              'See all →',
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w500,
                color: Color(0xFF716C69),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ==========================================================
  // NEW MATCHES
  // ==========================================================

  Widget _buildNewMatches() {
    return SizedBox(
      height: 80,
      child: ListView.separated(
        physics: const BouncingScrollPhysics(),
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(
          horizontal: 16,
        ),
        itemCount: _newMatches.length,
        separatorBuilder: (_, __) {
          return const SizedBox(width: 13);
        },
        itemBuilder: (context, index) {
          final match = _newMatches[index];

          return SizedBox(
            width: 54,
            child: Column(
              children: [
                Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Container(
                      width: 52,
                      height: 52,
                      padding: const EdgeInsets.all(2),
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: LinearGradient(
                          colors: [
                            Color(0xFFE17A91),
                            Color(0xFFD96A84),
                          ],
                        ),
                      ),
                      child: Container(
                        padding: const EdgeInsets.all(2),
                        decoration: const BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                        ),
                        child: ClipOval(
                          child: Image.network(
                            match.imageUrl,
                            fit: BoxFit.cover,
                            errorBuilder: (_, __, ___) {
                              return Container(
                                color: AppColors.primarySoft,
                                alignment: Alignment.center,
                                child: Text(
                                  match.name[0],
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.primary,
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      ),
                    ),

                    if (match.badge != null)
                      Positioned(
                        right: -3,
                        top: -4,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 4,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: match.badge == 'NEW'
                                ? const Color(0xFFE14F6E)
                                : const Color(0xFFE6A832),
                            borderRadius:
                            BorderRadius.circular(5),
                          ),
                          child: Text(
                            match.badge!,
                            style: const TextStyle(
                              fontSize: 7,
                              color: Colors.white,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),

                const SizedBox(height: 4),

                Text(
                  match.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w500,
                    color: Color(0xFF353130),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  // ==========================================================
  // FILTERS
  // ==========================================================

  Widget _buildFilters() {
    return SizedBox(
      height: 40,
      child: ListView.separated(
        physics: const BouncingScrollPhysics(),
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(
          horizontal: 16,
        ),
        itemCount: _filters.length,
        separatorBuilder: (_, __) {
          return const SizedBox(width: 8);
        },
        itemBuilder: (context, index) {
          final selected = _filterIndex == index;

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
              height: 32,
              padding: const EdgeInsets.symmetric(
                horizontal: 16,
              ),
              decoration: BoxDecoration(
                color: selected
                    ? const Color(0xFFD64D6A)
                    : Colors.white,
                borderRadius: BorderRadius.circular(17),
                border: Border.all(
                  color: selected
                      ? const Color(0xFFD64D6A)
                      : const Color(0xFFE9E4E1),
                ),
              ),
              alignment: Alignment.center,
              child: Text(
                _filters[index],
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                  color: selected
                      ? Colors.white
                      : const Color(0xFF5F5956),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  // ==========================================================
  // CONVERSATIONS
  // ==========================================================

  Widget _buildConversationList() {
    return ListView.separated(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(
        12,
        4,
        12,
        20,
      ),
      itemCount: _conversations.length,
      separatorBuilder: (_, __) {
        return const SizedBox(height: 9);
      },
      itemBuilder: (context, index) {
        final conversation = _conversations[index];

        return _ConversationCard(
          conversation: conversation,
          onTap: () {
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => ChatDetailPage(
                  name: conversation.name,
                ),
              ),
            );
          },
        );
      },
    );
  }
}

// ============================================================
// CONVERSATION CARD
// ============================================================

class _ConversationCard extends StatelessWidget {
  const _ConversationCard({
    required this.conversation,
    required this.onTap,
  });

  final _ConversationPreview conversation;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(17),
        child: Ink(
          padding: const EdgeInsets.fromLTRB(
            12,
            11,
            10,
            10,
          ),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(17),
            border: Border.all(
              color: const Color(0xFFEDE9E7),
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.055),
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
                child: Column(
                  crossAxisAlignment:
                  CrossAxisAlignment.start,
                  children: [
                    _buildNameRow(),

                    const SizedBox(height: 3),

                    _buildMessage(),

                    const SizedBox(height: 6),

                    _buildProgress(),
                  ],
                ),
              ),

              if (conversation.unread > 0)
                const SizedBox(width: 5),

              if (conversation.unread > 0)
                _buildUnread(),
            ],
          ),
        ),
      ),
    );
  }

  // ----------------------------------------------------------
  // AVATAR
  // ----------------------------------------------------------

  Widget _buildAvatar() {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        ClipOval(
          child: Image.network(
            conversation.imageUrl,
            width: 51,
            height: 51,
            fit: BoxFit.cover,
            errorBuilder: (_, __, ___) {
              return Container(
                width: 51,
                height: 51,
                color: AppColors.primarySoft,
                alignment: Alignment.center,
                child: Text(
                  conversation.name[0],
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                    color: AppColors.primary,
                  ),
                ),
              );
            },
          ),
        ),

        if (conversation.online)
          Positioned(
            right: -1,
            bottom: -1,
            child: Container(
              width: 12,
              height: 12,
              decoration: BoxDecoration(
                color: const Color(0xFF39B978),
                shape: BoxShape.circle,
                border: Border.all(
                  color: Colors.white,
                  width: 2,
                ),
              ),
            ),
          ),
      ],
    );
  }

  // ----------------------------------------------------------
  // NAME
  // ----------------------------------------------------------

  Widget _buildNameRow() {
    return Row(
      children: [
        Flexible(
          child: Text(
            '${conversation.name}, ${conversation.age}',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 13,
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
            color: const Color(0xFFFBE9EE),
            borderRadius: BorderRadius.circular(7),
          ),
          child: Text(
            '${conversation.matchPercent}% Match',
            style: const TextStyle(
              fontSize: 8,
              fontWeight: FontWeight.w700,
              color: Color(0xFFC75A73),
            ),
          ),
        ),

        const Spacer(),

        Text(
          conversation.time,
          style: const TextStyle(
            fontSize: 9,
            color: Color(0xFF99928F),
          ),
        ),
      ],
    );
  }

  // ----------------------------------------------------------
  // MESSAGE
  // ----------------------------------------------------------

  Widget _buildMessage() {
    return Text(
      conversation.message,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: TextStyle(
        fontSize: 11,
        height: 1.2,
        color: conversation.typing
            ? const Color(0xFFD64D6A)
            : const Color(0xFF65605D),
        fontWeight: conversation.typing
            ? FontWeight.w600
            : FontWeight.w400,
      ),
    );
  }

  // ----------------------------------------------------------
  // PROGRESS
  // ----------------------------------------------------------

  Widget _buildProgress() {
    return Row(
      children: [
        Expanded(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(5),
            child: Stack(
              children: [
                Container(
                  height: 4,
                  decoration: BoxDecoration(
                    color: const Color(0xFFECE7E4),
                    borderRadius: BorderRadius.circular(5),
                  ),
                ),

                FractionallySizedBox(
                  widthFactor: conversation.progress,
                  child: Container(
                    height: 4,
                    decoration: BoxDecoration(
                      color: const Color(0xFFD64D6A),
                      borderRadius: BorderRadius.circular(5),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),

        const SizedBox(width: 7),

        Flexible(
          child: Text(
            conversation.progressLabel,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 8,
              color: Color(0xFF8A8380),
            ),
          ),
        ),
      ],
    );
  }

  // ----------------------------------------------------------
  // UNREAD
  // ----------------------------------------------------------

  Widget _buildUnread() {
    return Container(
      width: 19,
      height: 19,
      decoration: const BoxDecoration(
        color: Color(0xFFD94D69),
        shape: BoxShape.circle,
      ),
      alignment: Alignment.center,
      child: Text(
        '${conversation.unread}',
        style: const TextStyle(
          color: Colors.white,
          fontSize: 9,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}