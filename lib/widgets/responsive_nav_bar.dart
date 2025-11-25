import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../main.dart';

class ResponsiveNavBar extends StatelessWidget {
  final String currentRoute;
  final String heroTag;
  const ResponsiveNavBar(
      {super.key, required this.currentRoute, required this.heroTag});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth > 600) {
          return _buildDesktopNavBar(context);
        } else {
          return _buildMobileNavBar(context);
        }
      },
    );
  }

  Widget _buildDesktopNavBar(BuildContext context) {
    final isDarkMode = FoxTerrierApp.of(context).isDarkMode;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 20),
      decoration: BoxDecoration(
        color: isDarkMode
            ? Theme.of(context).colorScheme.primaryContainer
            : Theme.of(context).colorScheme.secondary,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          _buildLogo(context),
          const SizedBox(width: 60),
          Expanded(
            child: Row(
              children: [
                _buildNavItem(context, 'Home', '/'),
                const SizedBox(width: 32),
                _buildNavItem(context, 'Über den Verband', '/about'),
                const SizedBox(width: 32),
                _buildNavItem(context, 'Rassen', '/breeds'),
                const Spacer(),
                // Dark mode toggle button
                IconButton(
                  icon: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 300),
                    transitionBuilder: (child, animation) {
                      return RotationTransition(
                        turns: animation,
                        child: FadeTransition(opacity: animation, child: child),
                      );
                    },
                    child: Icon(
                      isDarkMode ? Icons.light_mode : Icons.dark_mode,
                      key: ValueKey(isDarkMode),
                      color: Theme.of(context).colorScheme.tertiary,
                    ),
                  ),
                  onPressed: () => FoxTerrierApp.of(context).toggleTheme(),
                  tooltip: isDarkMode
                      ? 'Zum hellen Modus wechseln'
                      : 'Zum dunklen Modus wechseln',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMobileNavBar(BuildContext context) {
    final isDarkMode = FoxTerrierApp.of(context).isDarkMode;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      decoration: BoxDecoration(
        color: isDarkMode
            ? Theme.of(context).colorScheme.primaryContainer
            : Theme.of(context).colorScheme.secondary,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _buildLogo(context, isMobile: true),
          Row(
            children: [
              // Dark mode toggle button
              IconButton(
                icon: const Icon(Icons.menu, color: Colors.white),
                onPressed: () => _showMobileMenu(context),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildLogo(BuildContext context, {bool isMobile = false}) {
    return InkWell(
      onTap: () {
        if (currentRoute != '/') {
          Navigator.pushNamed(context, '/');
        }
      },
      child: Container(
        width: isMobile ? 40 : 50,
        height: isMobile ? 40 : 50,
        decoration: BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color:
                  Theme.of(context).colorScheme.tertiary.withValues(alpha: 0.3),
              blurRadius: 8,
            ),
          ],
        ),
        child: Icon(
          Icons.pets,
          color: Theme.of(context).colorScheme.primary,
          size: isMobile ? 24 : 28,
        ),
      ),
    );
  }

  Widget _buildNavItem(BuildContext context, String title, String route) {
    final isActive = currentRoute == route;
    return InkWell(
      onTap: () {
        if (currentRoute != route) {
          Navigator.pushNamed(context, route);
        }
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: isActive
                  ? Theme.of(context).colorScheme.tertiary
                  : Colors.transparent,
              width: 2,
            ),
          ),
        ),
        child: Text(
          title,
          style: GoogleFonts.poppins(
            color: isActive
                ? Theme.of(context).colorScheme.tertiary
                : Colors.white,
            fontSize: 16,
            fontWeight: isActive ? FontWeight.w600 : FontWeight.w500,
          ),
        ),
      ),
    );
  }

  void _showMobileMenu(BuildContext context) {
    final isDarkMode = FoxTerrierApp.of(context).isDarkMode;

    showModalBottomSheet(
      context: context,
      backgroundColor: isDarkMode
          ? Theme.of(context).colorScheme.primaryContainer
          : Theme.of(context).colorScheme.secondary,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 20),
            _buildMobileMenuItem(context, 'Home', '/', Icons.home),
            _buildMobileMenuItem(
                context, 'Über den Verband', '/about', Icons.info),
            _buildMobileMenuItem(context, 'Rassen', '/breeds', Icons.pets),
            const Divider(color: Colors.white24),
            ListTile(
              leading: Icon(
                isDarkMode ? Icons.light_mode : Icons.dark_mode,
                color: Theme.of(context).colorScheme.tertiary,
              ),
              title: Text(
                isDarkMode ? 'Heller Modus' : 'Dunkler Modus',
                style: GoogleFonts.poppins(
                  color: Colors.white,
                  fontWeight: FontWeight.w500,
                ),
              ),
              onTap: () {
                Navigator.pop(context);
                FoxTerrierApp.of(context).toggleTheme();
              },
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildMobileMenuItem(
    BuildContext context,
    String title,
    String route,
    IconData icon,
  ) {
    final isActive = currentRoute == route;
    return ListTile(
      leading: Icon(
        icon,
        color: isActive ? Theme.of(context).colorScheme.tertiary : Colors.white,
      ),
      title: Text(
        title,
        style: GoogleFonts.poppins(
          color:
              isActive ? Theme.of(context).colorScheme.tertiary : Colors.white,
          fontWeight: isActive ? FontWeight.w600 : FontWeight.w500,
        ),
      ),
      onTap: () {
        Navigator.pop(context);
        if (currentRoute != route) {
          Navigator.pushNamed(context, route);
        }
      },
    );
  }
}
