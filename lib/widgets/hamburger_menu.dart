import 'package:flutter/material.dart';
import '../core/theme.dart';
import '../core/mock_data.dart';

class HamburgerMenu extends StatelessWidget {
  final VoidCallback onProfile;
  final VoidCallback onSplit;
  final VoidCallback onClose;

  const HamburgerMenu({
    super.key,
    required this.onProfile,
    required this.onSplit,
    required this.onClose,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onClose,
      child: Container(
        color: Colors.black.withOpacity(0.5),
        child: Row(
          children: [
            Expanded(child: GestureDetector(onTap: onClose)),
            AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeOut,
              width: 280,
              height: double.infinity,
              decoration: const BoxDecoration(
                color: AppColors.bgDark,
                border: Border(
                  left: BorderSide(color: AppColors.border1),
                ),
              ),
              child: SafeArea(
                child: Column(
                  children: [
                    // Header
                    Padding(
                      padding: const EdgeInsets.all(20),
                      child: Row(
                        children: [
                          ClipOval(
                            child: Image.network(
                              MockData.userAvatar,
                              width: 48,
                              height: 48,
                              fit: BoxFit.cover,
                              errorBuilder: (c, e, s) => Container(
                                width: 48,
                                height: 48,
                                color: AppColors.surface2,
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  MockData.userName,
                                  style: TextStyle(
                                    color: AppColors.textPrimary,
                                    fontSize: 15,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                Text(
                                  MockData.userHandle,
                                  style: const TextStyle(
                                    color: AppColors.textMuted,
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          GestureDetector(
                            onTap: onClose,
                            child: const Icon(Icons.close_rounded,
                                color: AppColors.textMuted, size: 22),
                          ),
                        ],
                      ),
                    ),
                    const Divider(color: AppColors.border1, height: 1),
                    const SizedBox(height: 8),

                    // Menu items
                    _MenuItem(
                      icon: Icons.person_outline_rounded,
                      label: 'Profile',
                      onTap: () {
                        onClose();
                        onProfile();
                      },
                    ),
                    _MenuItem(
                      icon: Icons.receipt_long_outlined,
                      label: 'Velocity Split',
                      onTap: () {
                        onClose();
                        onSplit();
                      },
                    ),
                    _MenuItem(
                      icon: Icons.emoji_events_outlined,
                      label: 'Achievements',
                      onTap: onClose,
                    ),
                    _MenuItem(
                      icon: Icons.bar_chart_rounded,
                      label: 'Stats',
                      onTap: onClose,
                    ),
                    _MenuItem(
                      icon: Icons.group_outlined,
                      label: 'My Groups',
                      onTap: onClose,
                    ),
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                      child: Divider(color: AppColors.border1, height: 1),
                    ),
                    _MenuItem(
                      icon: Icons.notifications_outlined,
                      label: 'Notifications',
                      onTap: onClose,
                    ),
                    _MenuItem(
                      icon: Icons.settings_outlined,
                      label: 'Settings',
                      onTap: onClose,
                    ),
                    _MenuItem(
                      icon: Icons.help_outline_rounded,
                      label: 'Help & Support',
                      onTap: onClose,
                    ),
                    const Spacer(),

                    // App version
                    const Padding(
                      padding: EdgeInsets.all(20),
                      child: Text(
                        'Velocity v1.0.0',
                        style: TextStyle(
                          color: AppColors.textMuted,
                          fontSize: 11,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MenuItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _MenuItem({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        child: Row(
          children: [
            Icon(icon, color: AppColors.textSecondary, size: 20),
            const SizedBox(width: 14),
            Text(
              label,
              style: const TextStyle(
                color: AppColors.textPrimary,
                fontSize: 15,
                fontWeight: FontWeight.w500,
              ),
            ),
            const Spacer(),
            const Icon(Icons.chevron_right_rounded,
                color: AppColors.border2, size: 18),
          ],
        ),
      ),
    );
  }
}
