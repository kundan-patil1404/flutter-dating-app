import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../admirers/admirers_page.dart';
import '../../chat/chat_list_page.dart';
import '../../date_now/date_now_page.dart';
import '../../events/events_page.dart';
import '../../home/pages/home_page.dart';

/// Owns the bottom nav bar and keeps each tab's state alive via IndexedStack
/// (so scroll position / swipe progress on Home isn't lost when switching
/// tabs and coming back).
class RootNavScaffold extends StatefulWidget {
  const RootNavScaffold({super.key});

  @override
  State<RootNavScaffold> createState() => _RootNavScaffoldState();
}

class _RootNavScaffoldState extends State<RootNavScaffold> {
  int _index = 0;

  static const _pages = [
    HomePage(),
    DateNowPage(),
    AdmirersPage(),
    ChatListPage(),
    EventsPage(),
  ];

  static const _items = [
    (CupertinoIcons.home, 'Home'),
    (Icons.play_circle_outline_rounded, 'Date Now'),
    (Icons.favorite_border_rounded, 'Admirers'),
    (CupertinoIcons.chat_bubble, 'Chat'),
    (Icons.calendar_today_outlined, 'Events'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: _index, children: _pages),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _index,
        onTap: (i) => setState(() => _index = i),
        items: [
          for (final item in _items)
            BottomNavigationBarItem(
              icon: Icon(item.$1),
              activeIcon: Icon(item.$1,color: AppColors.primary),
              label: item.$2,
            ),
        ],
      ),
    );
  }
}
