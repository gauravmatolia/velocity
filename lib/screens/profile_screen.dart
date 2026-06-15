import 'package:flutter/material.dart';
import '../core/theme.dart';
import '../core/mock_data.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgBlack,
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          // Cover + profile header
          SliverAppBar(
            expandedHeight: 240,
            pinned: true,
            backgroundColor: AppColors.bgBlack,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back_ios_rounded,
                  size: 20, color: Colors.white),
              onPressed: () => Navigator.pop(context),
            ),
            actions: [
              IconButton(
                icon: const Icon(Icons.settings_outlined,
                    color: Colors.white, size: 22),
                onPressed: () {},
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                fit: StackFit.expand,
                children: [
                  Image.network(
                    'https://images.unsplash.com/photo-1558618666-fcd25c85cd64?w=600',
                    fit: BoxFit.cover,
                    errorBuilder: (c, e, s) => Container(
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                          colors: [Color(0xFF0D2818), Color(0xFF0A0A0A)],
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                        ),
                      ),
                    ),
                  ),
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          AppColors.bgBlack,
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Avatar + info
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: AppColors.primaryGreen,
                            width: 3,
                          ),
                        ),
                        child: ClipOval(
                          child: Image.network(
                            MockData.userAvatar,
                            width: 72,
                            height: 72,
                            fit: BoxFit.cover,
                            errorBuilder: (c, e, s) => Container(
                              width: 72,
                              height: 72,
                              color: AppColors.surface2,
                              child: const Icon(Icons.person,
                                  color: AppColors.textMuted, size: 36),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              MockData.userName,
                              style: const TextStyle(
                                color: AppColors.textPrimary,
                                fontSize: 20,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            Text(
                              MockData.userHandle,
                              style: const TextStyle(
                                color: AppColors.textMuted,
                                fontSize: 13,
                              ),
                            ),
                          ],
                        ),
                      ),
                      // Tier badge
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [
                              Color(0xFFD4A96A),
                              Color(0xFFF0C070),
                            ],
                          ),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: const [
                            Icon(Icons.military_tech_rounded,
                                size: 14, color: Colors.white),
                            SizedBox(width: 4),
                            Text(
                              'Gold',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // Level progress
                  _LevelProgressCard(),
                  const SizedBox(height: 20),

                  // Stats row
                  _ProfileStatsRow(),
                  const SizedBox(height: 24),

                  // Achievements
                  const Text(
                    'Achievements',
                    style: TextStyle(
                      color: AppColors.textPrimary,
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 12),
                  _AchievementsGrid(),
                  const SizedBox(height: 24),

                  // Recent Rides
                  const Text(
                    'Ride History',
                    style: TextStyle(
                      color: AppColors.textPrimary,
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 12),
                  ...MockData.recentRides
                      .map((ride) => _RideHistoryCard(ride: ride)),
                  const SizedBox(height: 80),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _LevelProgressCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface1,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border1),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    MockData.userLevelName,
                    style: const TextStyle(
                      color: AppColors.textPrimary,
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Text(
                    'Level ${MockData.userLevel}',
                    style: const TextStyle(
                      color: AppColors.primaryGreen,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
              const Text(
                '6500 / 10000 XP',
                style: TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 12,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: MockData.userExpProgress,
              backgroundColor: AppColors.surface3,
              valueColor: const AlwaysStoppedAnimation<Color>(
                  AppColors.primaryGreen),
              minHeight: 8,
            ),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Next: Speed Demon (Level 13)',
                style: TextStyle(
                  color: AppColors.textMuted,
                  fontSize: 11,
                ),
              ),
              Text(
                '${((1 - MockData.userExpProgress) * 10000).toStringAsFixed(0)} XP to go',
                style: const TextStyle(
                  color: AppColors.primaryGreen,
                  fontSize: 11,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          // Tier progression
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _TierDot(label: 'Bronze', isActive: false, isPast: true),
              _TierConnector(filled: true),
              _TierDot(label: 'Silver', isActive: false, isPast: true),
              _TierConnector(filled: true),
              _TierDot(label: 'Gold', isActive: true, isPast: false),
              _TierConnector(filled: false),
              _TierDot(label: 'Platinum', isActive: false, isPast: false),
              _TierConnector(filled: false),
              _TierDot(label: 'Diamond', isActive: false, isPast: false),
            ],
          ),
        ],
      ),
    );
  }
}

class _TierDot extends StatelessWidget {
  final String label;
  final bool isActive;
  final bool isPast;

  const _TierDot(
      {required this.label, required this.isActive, required this.isPast});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: isActive ? 14 : 10,
          height: isActive ? 14 : 10,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: isActive
                ? AppColors.primaryGreen
                : isPast
                    ? AppColors.primaryGreenDark.withOpacity(0.5)
                    : AppColors.surface3,
            border: isActive
                ? Border.all(
                    color: AppColors.primaryGreen.withOpacity(0.4),
                    width: 2,
                  )
                : null,
          ),
        ),
        const SizedBox(height: 3),
        Text(
          label,
          style: TextStyle(
            color: isActive
                ? AppColors.primaryGreen
                : isPast
                    ? AppColors.textMuted
                    : AppColors.border2,
            fontSize: 8,
            fontWeight: isActive ? FontWeight.w600 : FontWeight.w400,
          ),
        ),
      ],
    );
  }
}

class _TierConnector extends StatelessWidget {
  final bool filled;

  const _TierConnector({required this.filled});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        height: 2,
        color: filled
            ? AppColors.primaryGreenDark.withOpacity(0.5)
            : AppColors.surface3,
        margin: const EdgeInsets.only(bottom: 12),
      ),
    );
  }
}

class _ProfileStatsRow extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _ProfileStat(
            value: '${MockData.totalRides}',
            label: 'Rides',
          ),
        ),
        _VertDivider(),
        Expanded(
          child: _ProfileStat(
            value: '${MockData.totalDistance.toStringAsFixed(0)} km',
            label: 'Distance',
          ),
        ),
        _VertDivider(),
        Expanded(
          child: _ProfileStat(
            value: '${MockData.totalElevation} m',
            label: 'Elevation',
          ),
        ),
      ],
    );
  }
}

class _ProfileStat extends StatelessWidget {
  final String value;
  final String label;

  const _ProfileStat({required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            color: AppColors.textPrimary,
            fontSize: 18,
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: const TextStyle(
            color: AppColors.textMuted,
            fontSize: 12,
          ),
        ),
      ],
    );
  }
}

class _VertDivider extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 36,
      width: 1,
      color: AppColors.border1,
    );
  }
}

class _AchievementsGrid extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
        childAspectRatio: 0.85,
      ),
      itemCount: MockData.achievements.length,
      itemBuilder: (context, i) {
        final a = MockData.achievements[i];
        final earned = a['earned'] as bool;
        return Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: earned ? AppColors.surface1 : AppColors.surface1,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: earned
                  ? AppColors.primaryGreenDark.withOpacity(0.4)
                  : AppColors.border1,
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                a['emoji'] as String,
                style: TextStyle(
                  fontSize: 28,
                  color: earned ? null : Colors.white,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                a['title'] as String,
                style: TextStyle(
                  color: earned
                      ? AppColors.textPrimary
                      : AppColors.textMuted,
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                ),
                textAlign: TextAlign.center,
                maxLines: 2,
              ),
              if (earned && a['date'] != null)
                Text(
                  a['date'] as String,
                  style: const TextStyle(
                    color: AppColors.primaryGreen,
                    fontSize: 9,
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}

class _RideHistoryCard extends StatelessWidget {
  final Map<String, dynamic> ride;

  const _RideHistoryCard({required this.ride});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.surface1,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.border1),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Image.network(
              ride['image'] as String,
              width: 56,
              height: 56,
              fit: BoxFit.cover,
              errorBuilder: (c, e, s) => Container(
                width: 56,
                height: 56,
                color: AppColors.surface2,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  ride['name'] as String,
                  style: const TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  ride['date'] as String,
                  style: const TextStyle(
                    color: AppColors.textMuted,
                    fontSize: 11,
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    _MiniStat(label: ride['distance'] as String),
                    const SizedBox(width: 10),
                    _MiniStat(label: ride['duration'] as String),
                    const SizedBox(width: 10),
                    _MiniStat(label: ride['avgSpeed'] as String),
                  ],
                ),
              ],
            ),
          ),
          const Icon(Icons.chevron_right_rounded,
              color: AppColors.textMuted, size: 18),
        ],
      ),
    );
  }
}

class _MiniStat extends StatelessWidget {
  final String label;

  const _MiniStat({required this.label});

  @override
  Widget build(BuildContext context) {
    return Text(
      label,
      style: const TextStyle(
        color: AppColors.textSecondary,
        fontSize: 11,
      ),
    );
  }
}
