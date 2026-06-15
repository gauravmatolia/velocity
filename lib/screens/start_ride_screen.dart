import 'package:flutter/material.dart';
import '../core/theme.dart';

enum RideStage { select, liveRide, summary }

class StartRideScreen extends StatefulWidget {
  const StartRideScreen({super.key});

  @override
  State<StartRideScreen> createState() => _StartRideScreenState();
}

class _StartRideScreenState extends State<StartRideScreen> {
  RideStage _stage = RideStage.select;
  bool _isGroupRide = false;

  @override
  Widget build(BuildContext context) {
    switch (_stage) {
      case RideStage.select:
        return _SelectRideView(
          onStart: (isGroup) {
            setState(() {
              _isGroupRide = isGroup;
              _stage = RideStage.liveRide;
            });
          },
        );
      case RideStage.liveRide:
        return _LiveRideView(
          isGroupRide: _isGroupRide,
          onEnd: () => setState(() => _stage = RideStage.summary),
        );
      case RideStage.summary:
        return _RideSummaryView(
          onDone: () => setState(() => _stage = RideStage.select),
        );
    }
  }
}

// ─── Select Ride ──────────────────────────────────────────────────────────────

class _SelectRideView extends StatelessWidget {
  final void Function(bool isGroup) onStart;

  const _SelectRideView({required this.onStart});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgBlack,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 8),
              const Text(
                'Start a Ride',
                style: TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 28,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 4),
              const Text(
                'Choose your ride mode',
                style: TextStyle(
                  color: AppColors.textMuted,
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 32),

              // Solo Ride Card
              _RideModeCard(
                title: 'Solo Ride',
                subtitle: 'Ride at your own pace and track your stats',
                icon: Icons.person_rounded,
                gradient: const [Color(0xFF1A1A1A), Color(0xFF222222)],
                accentColor: AppColors.primaryGreen,
                features: const [
                  'GPS tracking',
                  'Real-time stats',
                  'Auto route saving',
                ],
                onTap: () => onStart(false),
              ),
              const SizedBox(height: 16),

              // Group Ride Card
              _RideModeCard(
                title: 'Group Ride',
                subtitle: 'Ride with your crew, stay connected',
                icon: Icons.group_rounded,
                gradient: const [Color(0xFF0D1B12), Color(0xFF152012)],
                accentColor: AppColors.primaryGreen,
                features: const [
                  'Live positions',
                  'Walkie-talkie',
                  'Group chat',
                ],
                onTap: () => onStart(true),
              ),

              const Spacer(),

              // Recent Activity
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.surface1,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppColors.border1),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: AppColors.greenSubtle,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Icon(Icons.history_rounded,
                          color: AppColors.primaryGreen, size: 20),
                    ),
                    const SizedBox(width: 12),
                    const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Last ride: Lonavala Weekend',
                          style: TextStyle(
                            color: AppColors.textPrimary,
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Text(
                          '87.4 km  ·  2h 34m  ·  Sun, 11 May',
                          style: TextStyle(
                            color: AppColors.textMuted,
                            fontSize: 11,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}

class _RideModeCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final List<Color> gradient;
  final Color accentColor;
  final List<String> features;
  final VoidCallback onTap;

  const _RideModeCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.gradient,
    required this.accentColor,
    required this.features,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: gradient,
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: AppColors.border1),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: accentColor.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Icon(icon, color: accentColor, size: 26),
                ),
                const Spacer(),
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 16, vertical: 10),
                  decoration: BoxDecoration(
                    color: accentColor,
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: const Text(
                    'Start',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            Text(
              title,
              style: const TextStyle(
                color: AppColors.textPrimary,
                fontSize: 20,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              subtitle,
              style: const TextStyle(
                color: AppColors.textSecondary,
                fontSize: 13,
              ),
            ),
            const SizedBox(height: 14),
            Wrap(
              spacing: 8,
              children: features.map((f) {
                return Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: accentColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                        color: accentColor.withOpacity(0.3)),
                  ),
                  child: Text(
                    f,
                    style: TextStyle(
                      color: accentColor,
                      fontSize: 11,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }
}

// ─── Live Ride ────────────────────────────────────────────────────────────────

class _LiveRideView extends StatelessWidget {
  final bool isGroupRide;
  final VoidCallback onEnd;

  const _LiveRideView({required this.isGroupRide, required this.onEnd});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgBlack,
      body: Stack(
        children: [
          // Map background
          Positioned.fill(
            child: CustomPaint(painter: _LiveMapPainter()),
          ),

          // Top HUD
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 8),
                        decoration: BoxDecoration(
                          color: Colors.black.withOpacity(0.7),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: AppColors.border2),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              width: 8,
                              height: 8,
                              decoration: const BoxDecoration(
                                color: AppColors.accentRed,
                                shape: BoxShape.circle,
                              ),
                            ),
                            const SizedBox(width: 6),
                            Text(
                              isGroupRide ? 'Group Ride' : 'Solo Ride',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Spacer(),
                      // Duration
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 8),
                        decoration: BoxDecoration(
                          color: Colors.black.withOpacity(0.7),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: AppColors.border2),
                        ),
                        child: const Text(
                          '01:23:45',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                            fontFeatures: [FontFeature.tabularFigures()],
                          ),
                        ),
                      ),
                    ],
                  ),

                  if (isGroupRide) ...[
                    const SizedBox(height: 12),
                    _buildGroupRiders(),
                  ],
                ],
              ),
            ),
          ),

          // Bottom stats panel
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(
              padding: EdgeInsets.only(
                top: 20,
                left: 20,
                right: 20,
                bottom: 20 + MediaQuery.of(context).padding.bottom,
              ),
              decoration: BoxDecoration(
                color: AppColors.bgBlack.withOpacity(0.92),
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(28),
                  topRight: Radius.circular(28),
                ),
                border: const Border(
                  top: BorderSide(color: AppColors.border1),
                ),
              ),
              child: Column(
                children: [
                  // Handle
                  Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: AppColors.border2,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Primary stats
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: const [
                      _LiveStat(value: '42.3', unit: 'km', label: 'Distance'),
                      _LiveStat(value: '67', unit: 'km/h', label: 'Speed'),
                      _LiveStat(value: '340', unit: 'm', label: 'Elevation'),
                    ],
                  ),
                  const SizedBox(height: 20),

                  // Secondary stats
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _SecondaryLiveStat(
                          icon: Icons.speed, label: 'Avg', value: '58.4 km/h'),
                      _SecondaryLiveStat(
                          icon: Icons.local_fire_department,
                          label: 'Calories',
                          value: '248 kcal'),
                      _SecondaryLiveStat(
                          icon: Icons.trending_up,
                          label: 'Max',
                          value: '112 km/h'),
                    ],
                  ),
                  const SizedBox(height: 24),

                  // Controls
                  Row(
                    children: [
                      if (isGroupRide)
                        Expanded(
                          child: GestureDetector(
                            child: Container(
                              height: 52,
                              decoration: BoxDecoration(
                                color: AppColors.surface2,
                                borderRadius: BorderRadius.circular(16),
                                border: Border.all(color: AppColors.border1),
                              ),
                              child: const Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(Icons.mic_rounded,
                                      color: AppColors.primaryGreen,
                                      size: 20),
                                  SizedBox(width: 6),
                                  Text(
                                    'Walkie',
                                    style: TextStyle(
                                      color: AppColors.textSecondary,
                                      fontSize: 13,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      if (isGroupRide) const SizedBox(width: 12),
                      Expanded(
                        flex: isGroupRide ? 1 : 0,
                        child: GestureDetector(
                          onTap: onEnd,
                          child: Container(
                            height: 52,
                            width: isGroupRide ? null : double.infinity,
                            decoration: BoxDecoration(
                              color: AppColors.accentRed,
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: const Center(
                              child: Text(
                                'End Ride',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 15,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGroupRiders() {
    final riders = [
      {'name': 'Priya', 'color': AppColors.primaryGreen, 'km': '42.1'},
      {'name': 'Rohan', 'color': AppColors.accentBlue, 'km': '42.5'},
      {'name': 'Sneha', 'color': const Color(0xFFD4A96A), 'km': '41.8'},
    ];

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: riders.map((r) {
          return Container(
            margin: const EdgeInsets.only(right: 8),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.black.withOpacity(0.7),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: (r['color'] as Color).withOpacity(0.5)),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: r['color'] as Color,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 6),
                Text(
                  '${r['name']} · ${r['km']} km',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 11,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }
}

class _LiveStat extends StatelessWidget {
  final String value;
  final String unit;
  final String label;

  const _LiveStat({
    required this.value,
    required this.unit,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        RichText(
          text: TextSpan(
            children: [
              TextSpan(
                text: value,
                style: const TextStyle(
                  color: AppColors.primaryGreen,
                  fontSize: 36,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -1,
                ),
              ),
              TextSpan(
                text: ' $unit',
                style: const TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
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

class _SecondaryLiveStat extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _SecondaryLiveStat({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 14, color: AppColors.textMuted),
        const SizedBox(width: 4),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: const TextStyle(
                color: AppColors.textMuted,
                fontSize: 10,
              ),
            ),
            Text(
              value,
              style: const TextStyle(
                color: AppColors.textSecondary,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

// ─── Ride Summary ─────────────────────────────────────────────────────────────

class _RideSummaryView extends StatelessWidget {
  final VoidCallback onDone;

  const _RideSummaryView({required this.onDone});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          physics: const BouncingScrollPhysics(),
          child: Column(
            children: [
              const SizedBox(height: 24),

              // Trophy
              Container(
                width: 72,
                height: 72,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: AppColors.greenGradient,
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.primaryGreen.withOpacity(0.3),
                      blurRadius: 24,
                      spreadRadius: 4,
                    ),
                  ],
                ),
                child: const Icon(Icons.emoji_events_rounded,
                    color: Colors.white, size: 36),
              ),
              const SizedBox(height: 16),

              const Text(
                'Ride Complete',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 28,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 4),
              const Text(
                'Lonavala Weekend Ride',
                style: TextStyle(
                  color: AppColors.primaryGreen,
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 24),

              // Map preview
              Container(
                height: 160,
                decoration: BoxDecoration(
                  color: const Color(0xFF0D1B12),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: AppColors.border1),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: CustomPaint(
                    painter: _SummaryMapPainter(),
                    size: const Size(double.infinity, 160),
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // Primary stats
              Row(
                children: [
                  Expanded(
                    child: _SummaryPrimaryStat(
                      value: '87.4',
                      unit: 'km',
                      label: 'Distance',
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _SummaryPrimaryStat(
                      value: '2h 34m',
                      unit: '',
                      label: 'Duration',
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),

              // Secondary stats grid
              GridView.count(
                crossAxisCount: 3,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                childAspectRatio: 1.3,
                children: const [
                  _SummarySecondaryStat(
                      icon: Icons.speed_rounded,
                      label: 'Avg Speed',
                      value: '34.2 km/h'),
                  _SummarySecondaryStat(
                      icon: Icons.flash_on_rounded,
                      label: 'Max Speed',
                      value: '78 km/h'),
                  _SummarySecondaryStat(
                      icon: Icons.terrain_rounded,
                      label: 'Elevation',
                      value: '820 m'),
                  _SummarySecondaryStat(
                      icon: Icons.local_fire_department_rounded,
                      label: 'Calories',
                      value: '640 kcal'),
                  _SummarySecondaryStat(
                      icon: Icons.star_rounded,
                      label: 'EXP Gained',
                      value: '+280 XP'),
                  _SummarySecondaryStat(
                      icon: Icons.trending_up_rounded,
                      label: 'Rank',
                      value: '#12 Today'),
                ],
              ),
              const SizedBox(height: 20),

              // Share buttons
              Row(
                children: [
                  Expanded(
                    child: GestureDetector(
                      child: Container(
                        height: 48,
                        decoration: BoxDecoration(
                          color: AppColors.surface1,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: AppColors.border1),
                        ),
                        child: const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.camera_alt_rounded,
                                size: 18, color: AppColors.textSecondary),
                            SizedBox(width: 6),
                            Text(
                              'Instagram',
                              style: TextStyle(
                                color: AppColors.textSecondary,
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: GestureDetector(
                      child: Container(
                        height: 48,
                        decoration: BoxDecoration(
                          color: AppColors.surface1,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: AppColors.border1),
                        ),
                        child: const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.bookmark_border_rounded,
                                size: 18, color: AppColors.textSecondary),
                            SizedBox(width: 6),
                            Text(
                              'Save',
                              style: TextStyle(
                                color: AppColors.textSecondary,
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // Done button
              GestureDetector(
                onTap: onDone,
                child: Container(
                  height: 56,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: AppColors.greenGradient,
                    ),
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.primaryGreen.withOpacity(0.3),
                        blurRadius: 16,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: const Center(
                    child: Text(
                      'Done',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }
}

class _SummaryPrimaryStat extends StatelessWidget {
  final String value;
  final String unit;
  final String label;

  const _SummaryPrimaryStat({
    required this.value,
    required this.unit,
    required this.label,
  });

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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ShaderMask(
            shaderCallback: (bounds) => const LinearGradient(
              colors: AppColors.greenGradient,
            ).createShader(bounds),
            child: Text(
              unit.isEmpty ? value : '$value $unit',
              style: const TextStyle(
                color: Colors.white,
                fontSize: 26,
                fontWeight: FontWeight.w800,
              ),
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
      ),
    );
  }
}

class _SummarySecondaryStat extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _SummarySecondaryStat({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: AppColors.surface1,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.border1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 16, color: AppColors.textMuted),
          const SizedBox(height: 4),
          Text(
            value,
            style: const TextStyle(
              color: AppColors.textPrimary,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
          Text(
            label,
            style: const TextStyle(
              color: AppColors.textMuted,
              fontSize: 10,
            ),
          ),
        ],
      ),
    );
  }
}

// Painters
class _LiveMapPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    // Background
    canvas.drawRect(
      Rect.fromLTWH(0, 0, size.width, size.height),
      Paint()..color = const Color(0xFF0A150E),
    );

    // Grid
    final gridPaint = Paint()
      ..color = const Color(0xFF1A3020).withOpacity(0.4)
      ..strokeWidth = 0.5;

    for (double x = 0; x < size.width; x += 32) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), gridPaint);
    }
    for (double y = 0; y < size.height; y += 32) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), gridPaint);
    }

    // Route
    final routePaint = Paint()
      ..color = AppColors.primaryGreen
      ..strokeWidth = 3
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final path = Path()
      ..moveTo(size.width * 0.1, size.height * 0.6)
      ..cubicTo(size.width * 0.3, size.height * 0.2, size.width * 0.5,
          size.height * 0.8, size.width * 0.7, size.height * 0.4)
      ..cubicTo(size.width * 0.8, size.height * 0.2, size.width * 0.85,
          size.height * 0.5, size.width * 0.9, size.height * 0.5);

    canvas.drawPath(path, routePaint);

    // Current position dot
    final dotPos = Offset(size.width * 0.7, size.height * 0.4);
    canvas.drawCircle(dotPos, 8, Paint()..color = AppColors.primaryGreen);
    canvas.drawCircle(
        dotPos,
        8,
        Paint()
          ..color = Colors.white
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _SummaryMapPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRect(
      Rect.fromLTWH(0, 0, size.width, size.height),
      Paint()..color = const Color(0xFF0A150E),
    );

    final gridPaint = Paint()
      ..color = const Color(0xFF1A3020).withOpacity(0.5)
      ..strokeWidth = 0.5;

    for (double x = 0; x < size.width; x += 24) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), gridPaint);
    }
    for (double y = 0; y < size.height; y += 24) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), gridPaint);
    }

    final routePaint = Paint()
      ..color = AppColors.primaryGreen
      ..strokeWidth = 2.5
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final path = Path()
      ..moveTo(size.width * 0.08, size.height * 0.7)
      ..cubicTo(size.width * 0.2, size.height * 0.3, size.width * 0.35,
          size.height * 0.6, size.width * 0.5, size.height * 0.35)
      ..cubicTo(size.width * 0.6, size.height * 0.15, size.width * 0.75,
          size.height * 0.55, size.width * 0.92, size.height * 0.45);

    canvas.drawPath(path, routePaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
