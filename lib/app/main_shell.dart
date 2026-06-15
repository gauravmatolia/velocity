import 'package:flutter/material.dart';
import '../screens/home_screen.dart';
import '../screens/maps_screen.dart';
import '../screens/start_ride_screen.dart';
import '../screens/groups_screen.dart';
import '../screens/split_screen.dart';
import '../screens/profile_screen.dart';
import '../widgets/velocity_header.dart';
import '../widgets/bottom_nav.dart';
import '../widgets/hamburger_menu.dart';
import '../core/theme.dart';

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell>
    with SingleTickerProviderStateMixin {
  int _currentIndex = 0;
  bool _menuOpen = false;
  late AnimationController _menuController;
  late Animation<Offset> _menuSlide;

  @override
  void initState() {
    super.initState();
    _menuController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 280),
    );
    _menuSlide = Tween<Offset>(
      begin: const Offset(1.0, 0.0),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(parent: _menuController, curve: Curves.easeOut),
    );
  }

  @override
  void dispose() {
    _menuController.dispose();
    super.dispose();
  }

  void _openMenu() {
    setState(() => _menuOpen = true);
    _menuController.forward();
  }

  void _closeMenu() {
    _menuController.reverse().then((_) {
      setState(() => _menuOpen = false);
    });
  }

  void _openProfile() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const ProfileScreen()),
    );
  }

  void _goToSplit() {
    setState(() => _currentIndex = 4);
  }

  Widget _buildScreen(int index) {
    switch (index) {
      case 0:
        return const HomeScreen();
      case 1:
        return const MapsScreen();
      case 2:
        return const StartRideScreen();
      case 3:
        return const GroupsScreen();
      case 4:
        return const SplitScreen();
      default:
        return const HomeScreen();
    }
  }

  @override
  Widget build(BuildContext context) {
    // StartRideScreen manages its own Scaffold
    if (_currentIndex == 2) {
      return Stack(
        children: [
          StartRideScreen(),
          if (_menuOpen) _buildMenuOverlay(),
        ],
      );
    }

    return Scaffold(
      backgroundColor: AppColors.bgBlack,
      extendBodyBehindAppBar: false,
      appBar: VelocityHeader(
        onProfileTap: _openProfile,
        onChatTap: () {},
        onNotificationTap: () {},
        onMenuTap: _openMenu,
      ),
      body: Stack(
        children: [
          _buildScreen(_currentIndex),
          if (_menuOpen)
            Positioned.fill(child: _buildMenuOverlay()),
        ],
      ),
      bottomNavigationBar: VelocityBottomNav(
        currentIndex: _currentIndex,
        onTap: (i) => setState(() => _currentIndex = i),
      ),
    );
  }

  Widget _buildMenuOverlay() {
    return SlideTransition(
      position: _menuSlide,
      child: HamburgerMenu(
        onProfile: _openProfile,
        onSplit: _goToSplit,
        onClose: _closeMenu,
      ),
    );
  }
}
