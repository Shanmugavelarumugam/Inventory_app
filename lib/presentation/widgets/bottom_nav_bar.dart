import 'package:flutter/material.dart';
import 'package:inventory_management/presentation/screens/ai_screen.dart';
import 'package:inventory_management/presentation/screens/dashboard_screen.dart';
import 'package:inventory_management/presentation/screens/inventory_screen.dart';
import 'package:inventory_management/presentation/screens/profile_screen.dart';
import 'package:inventory_management/presentation/screens/sales_screen.dart';

class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  int _selectedIndex = 0;

  final List<Widget> _screens = [
    const DashboardScreen(),
    const InventoryScreen(showBackButton: false),
    SalesScreen(),
    ProfileScreen(),
  ];

  // Lightened color palette
  final Color primaryBlue = const Color(0xFF1A5BC8); // Lightened from 0B47B0
  final Color primaryDarkBlue = const Color(
    0xFF0A32B8,
  ); // Lightened from 011096
  final Color accentColor = const Color(0xFF6FD4FF); // Lightened from 4FC3F7

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  void _onAITapped() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const AIScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          _screens[_selectedIndex],
          // New Beautiful Floating Navigation Bar
          Positioned(
            left: 16,
            right: 16,
            bottom: 16,
            child: _BeautifulNavBar(
              currentIndex: _selectedIndex,
              onTap: _onItemTapped,
              onAITapped: _onAITapped,
              primaryBlue: primaryBlue,
              primaryDarkBlue: primaryDarkBlue,
              accentColor: accentColor,
            ),
          ),
        ],
      ),
    );
  }
}

// Beautiful Redesigned Navigation Bar
class _BeautifulNavBar extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;
  final VoidCallback onAITapped;
  final Color primaryBlue;
  final Color primaryDarkBlue;
  final Color accentColor;

  const _BeautifulNavBar({
    required this.currentIndex,
    required this.onTap,
    required this.onAITapped,
    required this.primaryBlue,
    required this.primaryDarkBlue,
    required this.accentColor,
  });

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    // Responsive sizing based on screen dimensions
    final isSmallScreen = screenWidth < 360;
    final isLargeScreen = screenWidth > 400;
    final isTallScreen = screenHeight > 800;

    // Dynamic sizing
    final navBarHeight = isSmallScreen ? 65.0 : (isLargeScreen ? 75.0 : 70.0);
    final aiButtonSize = isSmallScreen ? 58.0 : (isLargeScreen ? 68.0 : 64.0);
    final iconSize = isSmallScreen ? 16.0 : (isLargeScreen ? 20.0 : 18.0);
    final fontSize = isSmallScreen ? 9.0 : (isLargeScreen ? 11.0 : 10.0);
    final itemIconSize = isSmallScreen ? 32.0 : (isLargeScreen ? 38.0 : 36.0);

    return SizedBox(
      height: navBarHeight + 10, // Extra space for AI button
      child: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          // Main Navigation Background
          Container(
            height: navBarHeight,
            margin: const EdgeInsets.only(top: 8), // Space for AI button
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: primaryDarkBlue.withOpacity(0.1), // Lighter shadow
                  blurRadius: 20,
                  offset: const Offset(0, 8),
                  spreadRadius: 2,
                ),
                BoxShadow(
                  color: primaryDarkBlue.withOpacity(0.05), // Lighter shadow
                  blurRadius: 5,
                  offset: const Offset(0, 2),
                ),
              ],
              border: Border.all(
                color: Colors.white.withOpacity(0.3),
                width: 1,
              ),
            ),
            child: Row(
              children: [
                // Dashboard
                _NavItem(
                  icon: Icons.dashboard_rounded,
                  label: 'Dashboard',
                  isActive: currentIndex == 0,
                  onTap: () => onTap(0),
                  iconSize: iconSize,
                  fontSize: fontSize,
                  itemIconSize: itemIconSize,
                  primaryBlue: primaryBlue,
                  primaryDarkBlue: primaryDarkBlue,
                ),
                // Inventory
                _NavItem(
                  icon: Icons.inventory_2_rounded,
                  label: 'Inventory',
                  isActive: currentIndex == 1,
                  onTap: () => onTap(1),
                  iconSize: iconSize,
                  fontSize: fontSize,
                  itemIconSize: itemIconSize,
                  primaryBlue: primaryBlue,
                  primaryDarkBlue: primaryDarkBlue,
                ),
                // AI Button Space - Expanded to take remaining space
                const Expanded(child: SizedBox()),
                // Sales
                _NavItem(
                  icon: Icons.shopping_cart_rounded,
                  label: 'Sales',
                  isActive: currentIndex == 2,
                  onTap: () => onTap(2),
                  iconSize: iconSize,
                  fontSize: fontSize,
                  itemIconSize: itemIconSize,
                  primaryBlue: primaryBlue,
                  primaryDarkBlue: primaryDarkBlue,
                ),
                // Profile
                _NavItem(
                  icon: Icons.person_rounded,
                  label: 'Profile',
                  isActive: currentIndex == 3,
                  onTap: () => onTap(3),
                  iconSize: iconSize,
                  fontSize: fontSize,
                  itemIconSize: itemIconSize,
                  primaryBlue: primaryBlue,
                  primaryDarkBlue: primaryDarkBlue,
                ),
              ],
            ),
          ),

          // AI Center Button - Beautiful Design
          Positioned(
            top: 0,
            child: _AICenterButton(
              onTap: onAITapped,
              buttonSize: aiButtonSize,
              iconSize: iconSize * 1.6, // AI icon is larger
              primaryBlue: primaryBlue,
              primaryDarkBlue: primaryDarkBlue,
              accentColor: accentColor,
            ),
          ),
        ],
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isActive;
  final VoidCallback onTap;
  final double iconSize;
  final double fontSize;
  final double itemIconSize;
  final Color primaryBlue;
  final Color primaryDarkBlue;

  const _NavItem({
    required this.icon,
    required this.label,
    required this.isActive,
    required this.onTap,
    required this.iconSize,
    required this.fontSize,
    required this.itemIconSize,
    required this.primaryBlue,
    required this.primaryDarkBlue,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 2, vertical: 6),
            padding: const EdgeInsets.symmetric(vertical: 4),
            constraints: const BoxConstraints(
              minHeight: 50, // Ensure minimum height
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                // Animated Icon Container
                Container(
                  width: itemIconSize,
                  height: itemIconSize,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: isActive
                        ? LinearGradient(
                            colors: [primaryBlue, primaryDarkBlue],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          )
                        : null,
                    color: isActive ? null : Colors.transparent,
                    boxShadow: isActive
                        ? [
                            BoxShadow(
                              color: primaryBlue.withOpacity(
                                0.3,
                              ), // Lighter shadow
                              blurRadius: 6,
                              offset: const Offset(0, 3),
                            ),
                          ]
                        : null,
                  ),
                  child: Icon(
                    icon,
                    size: iconSize,
                    color: isActive ? Colors.white : const Color(0xFF9E9E9E),
                  ),
                ),
                const SizedBox(height: 2), // Reduced spacing
                // Label
                Text(
                  label,
                  style: TextStyle(
                    fontSize: fontSize,
                    fontWeight: isActive ? FontWeight.w700 : FontWeight.w500,
                    color: isActive ? primaryBlue : const Color(0xFF9E9E9E),
                    height: 1.0,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _AICenterButton extends StatelessWidget {
  final VoidCallback onTap;
  final double buttonSize;
  final double iconSize;
  final Color primaryBlue;
  final Color primaryDarkBlue;
  final Color accentColor;

  const _AICenterButton({
    required this.onTap,
    required this.buttonSize,
    required this.iconSize,
    required this.primaryBlue,
    required this.primaryDarkBlue,
    required this.accentColor,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      shape: const CircleBorder(),
      elevation: 12,
      shadowColor: primaryBlue.withOpacity(0.3),
      child: Container(
        width: buttonSize,
        height: buttonSize,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: LinearGradient(
            colors: [primaryBlue, primaryDarkBlue],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          boxShadow: [
            BoxShadow(
              color: primaryBlue.withOpacity(0.3),
              blurRadius: 15,
              offset: const Offset(0, 8),
              spreadRadius: 2,
            ),
            BoxShadow(
              color: primaryDarkBlue.withOpacity(0.2),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
          border: Border.all(color: Colors.white.withOpacity(0.3), width: 3),
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(buttonSize / 2),
            child: Center(
              child: SizedBox(
                width: iconSize, // Sync with other icons
                height: iconSize,
                child: Image.asset(
                  'assets/images/ai_logo.png',
                  fit: BoxFit.contain,
                  color: Colors.white, // Apply tint like other icons
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
