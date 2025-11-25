import 'package:flutter/material.dart';
import 'package:foxterrier_web/widgets/footer.dart';
import 'package:google_fonts/google_fonts.dart';

import '../widgets/responsive_nav_bar.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with TickerProviderStateMixin {
  late ScrollController _scrollController;
  late AnimationController _lightModeImageOpacityController;
  late AnimationController _darkModeImageOpacityController;
  @override
  void initState() {
    _scrollController = ScrollController();
    _lightModeImageOpacityController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
      lowerBound: 0,
      upperBound: .6,
    );
    _darkModeImageOpacityController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
      lowerBound: 0,
      upperBound: 1,
    );
    Future.delayed(const Duration(milliseconds: 200), () {
      if (mounted) {
        // Add this check
        _lightModeImageOpacityController.forward();
        _darkModeImageOpacityController.forward();
      }
    });

    super.initState();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _lightModeImageOpacityController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final opacityController = isDarkMode
        ? _darkModeImageOpacityController
        : _lightModeImageOpacityController;
    return Scaffold(
      body: CustomScrollView(
        controller: _scrollController,
        slivers: [
          _buildSliverAppBar(context, opacityController),
          SliverToBoxAdapter(
            child: Column(
              children: [
                _buildWelcomeSection(context),
                _buildStatsCards(context),
                const SizedBox(
                  height: 16,
                ),
                _buildInfoCards(context),
                const SizedBox(
                  height: 16,
                ),
                const Footer(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeroContent(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isTablet = constraints.maxWidth < 1000;
        final isMobile = constraints.maxWidth < 800;
        return Padding(
          padding: EdgeInsets.symmetric(
            horizontal: isMobile ? 20 : 60,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 800),
                child: Text(
                  'Deutscher Foxterrier-Verband e.V.',
                  style: GoogleFonts.poppins(
                    fontSize: isMobile
                        ? 25
                        : isTablet
                            ? 32
                            : 56,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    height: 1.2,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Container(
                width: 100,
                height: 4,
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.tertiary,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: 24),
              Text(
                'Ihr Ansprechpartner für Glatthaar- und Drahthaar-Foxterrier',
                style: GoogleFonts.poppins(
                  fontSize: isMobile
                      ? 18
                      : isTablet
                          ? 20
                          : 24,
                  fontWeight: FontWeight.w400,
                  color: Colors.white.withValues(alpha: 0.95),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildSliverAppBar(
      BuildContext context, AnimationController controller) {
    final double screenWidth = MediaQuery.of(context).size.width;

    final bool isMobile = screenWidth < 600;
    final bool isTablet = screenWidth < 1000;
    return SliverAppBar(
      expandedHeight: isMobile
          ? 400
          : isTablet
              ? 500
              : 600,
      collapsedHeight: 80,
      pinned: true,
      elevation: 0,
      automaticallyImplyLeading: false,
      backgroundColor: Theme.of(context).colorScheme.primary,
      flexibleSpace: LayoutBuilder(
        builder: (context, constraints) {
          final isCollapsed = constraints.maxHeight <= kToolbarHeight + 60;
          return FlexibleSpaceBar(
            titlePadding: EdgeInsets.zero,
            title: isCollapsed
                ? const ResponsiveNavBar(currentRoute: '/', heroTag: 'navbar')
                : null,
            background: Stack(
              fit: StackFit.expand,
              children: [
                // Hero image background
                Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Theme.of(context).colorScheme.primary,
                        Theme.of(context).colorScheme.secondary,
                      ],
                    ),
                  ),
                  child: Container(
                    color: Theme.of(context).colorScheme.secondary,
                    child: AnimatedCrossFade(
                      duration: const Duration(milliseconds: 500),
                      crossFadeState:
                          Theme.of(context).brightness == Brightness.dark
                              ? CrossFadeState.showSecond
                              : CrossFadeState.showFirst,
                      firstChild: Image.asset(
                        'assets/images/fox_t.jpg',
                        opacity: controller,
                        fit: BoxFit.cover,
                        width: double.infinity,
                        height: double.infinity,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            color: Theme.of(context).colorScheme.secondary,
                          );
                        },
                      ),
                      secondChild: Image.asset(
                        'assets/images/fox_t_d.jpg',
                        opacity: controller,
                        fit: BoxFit.cover,
                        width: double.infinity,
                        height: double.infinity,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            color: Theme.of(context).colorScheme.secondary,
                          );
                        },
                      ),
                      layoutBuilder:
                          (topChild, topChildKey, bottomChild, bottomChildKey) {
                        return Stack(
                          fit: StackFit.expand,
                          children: [
                            Positioned.fill(
                                key: bottomChildKey, child: bottomChild),
                            Positioned.fill(key: topChildKey, child: topChild),
                          ],
                        );
                      },
                    ),
                  ),
                ),
                // Gradient overlay
                Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.black.withValues(alpha: 0.1),
                        Colors.black.withValues(alpha: 0.6),
                      ],
                    ),
                  ),
                ),
                // Navigation bar at the top
                const Positioned(
                  top: 0,
                  left: 0,
                  right: 0,
                  child: ResponsiveNavBar(currentRoute: '/', heroTag: 'navbar'),
                ),
                // Hero content
                Positioned(
                  top: isMobile
                      ? 70
                      : isTablet
                          ? 85
                          : 85,
                  left: 0,
                  right: isMobile
                      ? screenWidth - 100
                      : isTablet
                          ? screenWidth - 150
                          : screenWidth - 250,
                  child: const DanglingLogo(imagePath: 'assets/logos/logo.png'),
                ),
                Positioned(
                  bottom: isMobile
                      ? 40
                      : isTablet
                          ? 60
                          : 80,
                  left: 0,
                  right: 0,
                  child: _buildHeroContent(context),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildWelcomeSection(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return LayoutBuilder(
      builder: (context, constraints) {
        final isMobile = constraints.maxWidth < 600;
        final isTablet = constraints.maxWidth < 1000;

        return Container(
          padding: EdgeInsets.all(isMobile ? 24 : 80),
          color: isDarkMode ? const Color(0xFF121212) : Colors.white,
          child: Column(
            children: [
              Text(
                'Herzlich Willkommen',
                style: GoogleFonts.poppins(
                  fontSize: isMobile
                      ? 32
                      : isTablet
                          ? 35
                          : 48,
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).colorScheme.primary,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              Container(
                constraints: const BoxConstraints(maxWidth: 900),
                child: Text(
                  'Wir freuen uns, dass Sie auf unsere Website gekommen sind. Hier finden Sie Informationen rund um die beiden Rassen Glatthaar- und Drahthaar-Foxterrier, als vielseitiger Jagdgebrauchs-, Sport- und Familienhund, Informationen zur Pflege und Haltung, zum Charakter und Wesen sowie Informationen über den Deutschen Foxterrier-Verband e.V.',
                  style: GoogleFonts.poppins(
                    fontSize: isMobile ? 16 : 18,
                    height: 1.8,
                    color: isDarkMode ? Colors.grey[300] : Colors.grey[700],
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(height: 32),
              Wrap(
                children: [
                  _buildBadge(context, 'FCI', Icons.verified),
                  _buildBadge(context, 'VDH', Icons.verified),
                  _buildBadge(context, 'JGHV', Icons.verified),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildBadge(BuildContext context, String text, IconData icon) {
    return Container(
      margin: const EdgeInsets.all(8),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.tertiary.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: Theme.of(context).colorScheme.tertiary,
          width: 2,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            color: Theme.of(context).colorScheme.tertiary,
            size: 20,
          ),
          const SizedBox(width: 8),
          Text(
            text,
            style: GoogleFonts.poppins(
              color: Theme.of(context).colorScheme.primary,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatsCards(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    final cards = [
      {
        'title': 'Welpen',
        'subtitle': 'Verfügbar',
        'icon': Icons.pets,
        'color': const Color(0xFF4A7C2C),
        'count': 82,
      },
      {
        'title': 'Züchter',
        'subtitle': 'Registriert',
        'icon': Icons.verified_user_rounded,
        'color': const Color(0xFF2D5016),
        'count': 45,
      },
      {
        'title': 'Events',
        'subtitle': 'Geplant',
        'icon': Icons.event_available_rounded,
        'color': const Color(0xFFD4AF37),
        'count': 8,
      },
      {
        'title': 'Mitglieder',
        'subtitle': 'Aktiv',
        'icon': Icons.people_rounded,
        'color': const Color(0xFF5D9B3C),
        'count': 320,
      },
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        final isMobile = constraints.maxWidth < 800;
        return Container(
          padding: EdgeInsets.symmetric(
            horizontal: isMobile ? 24 : 80,
            vertical: 40,
          ),
          color: isDarkMode ? const Color(0xFF1A1A1A) : Colors.grey[50],
          child: Column(
            children: [
              Text(
                'Was haben wir?',
                style: GoogleFonts.poppins(
                  fontSize: isMobile ? 28 : 40,
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
              const SizedBox(height: 48),
              Wrap(
                spacing: 24,
                runSpacing: 24,
                alignment: WrapAlignment.center,
                children: List<Widget>.generate(
                  4,
                  (index) {
                    return _buildStatCardWidget(
                        context,
                        isMobile,
                        cards[index]['title'].toString(),
                        cards[index]['subtitle'].toString(),
                        cards[index]['icon'] as IconData,
                        cards[index]['count'] as int);
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildStatCardWidget(
      BuildContext context,
      bool isMobile,
      final String title,
      final String subTitle,
      final IconData icon,
      final int count) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return SizedBox(
      width: isMobile ? double.infinity : 235,
      child: Card(
        elevation: 8,
        shadowColor: Colors.black.withValues(alpha: 0.1),
        child: InkWell(
          onTap: () {},
          borderRadius: BorderRadius.circular(16),
          child: Padding(
            padding: const EdgeInsets.all(8),
            child: Column(
              children: [
                Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    color: Theme.of(context)
                        .colorScheme
                        .primary
                        .withValues(alpha: 0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    icon,
                    size: 25,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                ),
                const SizedBox(height: 24),
                Text(
                  title,
                  style: GoogleFonts.poppins(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 12),
                Text(
                  count.toString(),
                  style: GoogleFonts.poppins(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                    color: isDarkMode ? Colors.grey[400] : Colors.grey[600],
                    height: 1.6,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildInfoCard(
    BuildContext context,
    String title,
    String description,
    IconData icon,
    bool isMobile,
  ) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return SizedBox(
      width: isMobile ? double.infinity : 320,
      child: Card(
        elevation: 8,
        shadowColor: Colors.black.withValues(alpha: 0.1),
        child: InkWell(
          onTap: () {},
          borderRadius: BorderRadius.circular(16),
          child: Padding(
            padding: const EdgeInsets.all(32),
            child: Column(
              children: [
                Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    color: Theme.of(context)
                        .colorScheme
                        .primary
                        .withValues(alpha: 0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    icon,
                    size: 40,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                ),
                const SizedBox(height: 24),
                Text(
                  title,
                  style: GoogleFonts.poppins(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 12),
                Text(
                  description,
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    color: isDarkMode ? Colors.grey[400] : Colors.grey[600],
                    height: 1.6,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildQuickLinkButton(
    BuildContext context,
    String text,
    IconData icon,
    bool isMobile,
  ) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return SizedBox(
      width: isMobile ? double.infinity : 320,
      child: Card(
        elevation: 4,
        shadowColor: Colors.black.withValues(alpha: 0.1),
        child: InkWell(
          onTap: () {},
          borderRadius: BorderRadius.circular(16),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: Theme.of(context)
                        .colorScheme
                        .primary
                        .withValues(alpha: 0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    icon,
                    size: 20,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                ),
                const SizedBox(width: 12),
                Flexible(
                  child: Text(
                    text,
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: isDarkMode ? Colors.grey[300] : Colors.grey[800],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildInfoCards(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return LayoutBuilder(
      builder: (context, constraints) {
        final isMobile = constraints.maxWidth < 600;
        return Container(
          padding: EdgeInsets.symmetric(
            horizontal: isMobile ? 24 : 80,
            vertical: 40,
          ),
          color: isDarkMode ? const Color(0xFF1A1A1A) : Colors.grey[50],
          child: Column(
            children: [
              Text(
                'Was bieten wir?',
                style: GoogleFonts.poppins(
                  fontSize: isMobile ? 28 : 40,
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
              const SizedBox(height: 48),
              Wrap(
                spacing: 24,
                runSpacing: 24,
                alignment: WrapAlignment.center,
                children: [
                  _buildInfoCard(
                    context,
                    'Züchterverzeichnis',
                    'Finden Sie seriöse Züchter für Ihren Foxterrier',
                    Icons.people,
                    isMobile,
                  ),
                  _buildInfoCard(
                    context,
                    'Wurfplanungen',
                    'Aktuelle Wurfplanungen unserer Züchter',
                    Icons.calendar_today,
                    isMobile,
                  ),
                  _buildInfoCard(
                    context,
                    'Welpen & Hunde',
                    'Aktuelle Welpenmeldungen und erwachsene Hunde',
                    Icons.pets,
                    isMobile,
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildQuickKLinkCards(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return LayoutBuilder(
      builder: (context, constraints) {
        final isMobile = constraints.maxWidth < 600;
        return Container(
          padding: EdgeInsets.symmetric(
            horizontal: isMobile ? 24 : 80,
            vertical: 40,
          ),
          color: isDarkMode ? const Color(0xFF1A1A1A) : Colors.grey[50],
          child: Column(
            children: [
              Text(
                'Schnellzugriff',
                style: GoogleFonts.poppins(
                  fontSize: isMobile ? 28 : 40,
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
              const SizedBox(height: 48),
              Wrap(
                spacing: 16,
                runSpacing: 16,
                alignment: WrapAlignment.center,
                children: [
                  _buildQuickLinkButton(
                      context, 'Wir haben Welpen', Icons.favorite, isMobile),
                  _buildQuickLinkButton(context, 'Foxterrier in Not',
                      Icons.help_outline, isMobile),
                  _buildQuickLinkButton(
                      context, 'Erwachsene Hunde', Icons.pets, isMobile),
                ],
              )
            ],
          ),
        );
      },
    );
  }
}

class DanglingLogo extends StatefulWidget {
  final String imagePath;

  const DanglingLogo({
    super.key,
    required this.imagePath,
  });

  @override
  State<DanglingLogo> createState() => _DanglingLogoState();
}

class _DanglingLogoState extends State<DanglingLogo>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _swingAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat(reverse: true);

    _swingAnimation = Tween<double>(begin: -0.1, end: 0.1).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOutSine),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 600;
    final isTablet = MediaQuery.of(context).size.width < 1000;
    final double sizeHeight = isMobile
        ? 85
        : isTablet
            ? 125
            : 200;
    final double sizeWidth = isMobile
        ? 85
        : isTablet
            ? 125
            : 200;
    return Column(
      children: [
        Container(
          height: isMobile ? 3 : 5,
          width: isMobile ? 3 : 5,
          decoration: BoxDecoration(
            color: Colors.grey.shade300,
            shape: BoxShape.circle,
          ),
        ),
        AnimatedBuilder(
          animation: _swingAnimation,
          builder: (context, child) {
            return Transform.rotate(
              angle: _swingAnimation.value,
              alignment: Alignment.topCenter,
              child: SizedBox(
                height: isMobile ? 150 : 225,
                width: isMobile ? 150 : 225,
                child: Stack(
                  alignment: Alignment.topCenter,
                  children: [
                    // Wire or hook
                    Container(
                      height: isMobile ? 60 : 80,
                      width: isMobile ? 1 : 2,
                      color: Colors.grey.shade300,
                    ),
                    // Logo (slightly below the hook)
                    Positioned(
                      top: isMobile
                          ? 15
                          : isTablet
                              ? 20
                              : 30,
                      left: 0,
                      right: 0,
                      child: Image.asset(
                        widget.imagePath,
                        height: sizeHeight,
                        width: sizeWidth,
                        fit: BoxFit.contain,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}
