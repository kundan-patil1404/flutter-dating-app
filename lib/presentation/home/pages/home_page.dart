import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/di/injector.dart';
import '../../../core/theme/app_colors.dart';
import '../bloc/home_bloc.dart';
import '../widgets/compliment_sheet.dart';
import '../widgets/home_error_view.dart';
import '../widgets/home_loading_view.dart';
import '../widgets/home_top_bar.dart';
import '../widgets/profile_detail_body.dart';
import '../widgets/profile_photo_card.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<HomeBloc>()..add(const HomeProfilesRequested()),
      child: const _HomeView(),
    );
  }
}

class _HomeView extends StatefulWidget {
  const _HomeView();

  @override
  State<_HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<_HomeView> {
  // Horizontal drag offset for the like/pass swipe gesture on the card.
  Offset _dragOffset = Offset.zero;
  static const double _swipeThreshold = 120;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: HomeTopBar(
        dailyCount: 25,
        hasUnreadNotifications: true,
        onMenuTap: () {},
        onNotificationsTap: () => Navigator.of(context).pushNamed('/notifications'),
      ),
      body: BlocBuilder<HomeBloc, HomeState>(
        builder: (context, state) {
          switch (state.status) {
            case HomeStatus.initial:
            case HomeStatus.loading:
              return const HomeLoadingView();
            case HomeStatus.error:
              return HomeErrorView(
                message: state.errorMessage ?? 'Something went wrong.',
                onRetry: () => context.read<HomeBloc>().add(const HomeProfilesRequested()),
              );
            case HomeStatus.success:
            case HomeStatus.refreshing:
              if (!state.hasMoreProfiles) {
                return _EmptyStackView(
                  onRefresh: () => context.read<HomeBloc>().add(const HomeProfilesRefreshed()),
                );
              }
              return _buildContent(context, state);
          }
        },
      ),
    );
  }

  Widget _buildContent(BuildContext context, HomeState state) {
    final currentIndex = state.currentIndex;
    final profile = state.currentProfile!;
    final currentProfile = state.profiles[currentIndex];

    final nextProfile =
    currentIndex + 1 < state.profiles.length
        ? state.profiles[currentIndex + 1]
        : null;
    return RefreshIndicator(
      color: AppColors.primary,
      onRefresh: () async {
        context.read<HomeBloc>().add(const HomeProfilesRefreshed());
        await Future<void>.delayed(const Duration(milliseconds: 400));
      },
      child: NestedScrollView(
        headerSliverBuilder: (context, innerBoxScrolled) => [
          SliverToBoxAdapter(
            child: SizedBox(
              height: MediaQuery.of(context).size.height * 0.82,
              child: GestureDetector(
                onPanUpdate: (details) => setState(() => _dragOffset += details.delta),
                onPanEnd: (_) => _handleSwipeEnd(context, profile.id),
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    if (nextProfile != null)
                      Transform.scale(
                        scale: 0.96,
                        child: ProfilePhotoCard(
                          profile: nextProfile,
                          onRefresh: () {},
                          onMore: () {},
                          onRoseTap: () {}, dragOffSet: _dragOffset,
                        ),
                      ),
                    Transform.translate(
                      offset: _dragOffset,
                      child: Transform.rotate(
                        angle: _dragOffset.dx / 800,
                        child: ProfilePhotoCard(
                          key: ValueKey(profile.id),
                          profile: profile,
                          onRefresh: () => context.read<HomeBloc>().add(const HomeProfilesRefreshed()),
                          onMore: () {},
                          onRoseTap: () => ComplimentSheet.show(context, profileName: profile.name), dragOffSet: _dragOffset,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
        body: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          children: [
            ProfileDetailBody(key: ValueKey('detail-${profile.id}'), profile: profile),
          ],
        ),
      ),
    );
  }

  void _handleSwipeEnd(BuildContext context, String profileId) {
    if (_dragOffset.dx.abs() > _swipeThreshold) {
      context.read<HomeBloc>().add(const HomeCardSwiped());
    }
    setState(() => _dragOffset = Offset.zero);
  }
  
}

class _EmptyStackView extends StatelessWidget {
  const _EmptyStackView({required this.onRefresh});
  final VoidCallback onRefresh;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.favorite_border_rounded, size: 48, color: AppColors.textMuted),
          const SizedBox(height: 12),
          const Text("You're all caught up!", style: TextStyle(fontWeight: FontWeight.w600)),
          const SizedBox(height: 4),
          const Text('Check back later for new profiles.', style: TextStyle(color: AppColors.textSecondary)),
          const SizedBox(height: 16),
          ElevatedButton(onPressed: onRefresh, child: const Text('Refresh')),
        ],
      ),
    );
  }
}
