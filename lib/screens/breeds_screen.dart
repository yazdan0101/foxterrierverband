import 'package:flutter/material.dart';
import 'package:foxterrier_web/widgets/footer.dart';
import 'package:google_fonts/google_fonts.dart';

import '../widgets/responsive_nav_bar.dart';

class BreedsScreen extends StatefulWidget {
  const BreedsScreen({super.key});

  @override
  State<BreedsScreen> createState() => _BreedsScreenState();
}

class _BreedsScreenState extends State<BreedsScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          _buildSliverAppBar(context),
          SliverToBoxAdapter(
            child: Column(
              children: [
                _buildIntroSection(context),
                _buildBreedsContent(context),
                _buildCharacteristicsSection(context),
                const Footer(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSliverAppBar(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;
    final isTablet = screenWidth < 1000;
    final isMobile = screenWidth < 800;
    return SliverAppBar(
      expandedHeight: 80,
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
                ? const ResponsiveNavBar(
                    currentRoute: '/breeds', heroTag: 'navbar')
                : null,
            background: Stack(
              fit: StackFit.expand,
              children: [
                Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topRight,
                      end: Alignment.bottomLeft,
                      colors: [
                        Theme.of(context).colorScheme.secondary,
                        Theme.of(context).colorScheme.primary,
                      ],
                    ),
                  ),
                ),
                Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.black.withValues(alpha: 0.2),
                        Colors.black.withValues(alpha: 0.5),
                      ],
                    ),
                  ),
                ),
                const Positioned(
                  top: 0,
                  left: 0,
                  right: 0,
                  child: ResponsiveNavBar(
                      currentRoute: '/breeds', heroTag: 'navbar'),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildHeaderContent(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isMobile = constraints.maxWidth < 800;
        final isTablet = constraints.maxWidth < 1000;
        return Padding(
          padding: EdgeInsets.symmetric(horizontal: isMobile ? 24 : 60),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Foxterrier-Rassen',
                style: GoogleFonts.poppins(
                  fontSize: isMobile
                      ? 30
                      : isTablet
                          ? 40
                          : 56,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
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
            ],
          ),
        );
      },
    );
  }

  Widget _buildIntroSection(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return LayoutBuilder(
      builder: (context, constraints) {
        final isMobile = constraints.maxWidth < 800;
        return Container(
          padding: EdgeInsets.all(isMobile ? 24 : 80),
          color: isDarkMode ? const Color(0xFF121212) : Colors.white,
          child: Container(
            constraints: const BoxConstraints(maxWidth: 1000),
            child: Column(
              children: [
                Text(
                  'Zwei Rassen, eine Familie',
                  style: GoogleFonts.poppins(
                    fontSize: isMobile ? 28 : 40,
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 24),
                Text(
                  'Der Foxterrier ist in zwei Varietäten bekannt: Glatthaar und Drahthaar. Beide Rassen teilen den gleichen Ursprung als vielseitige Jagdhunde, unterscheiden sich jedoch in ihrem Erscheinungsbild und ihrer Fellpflege.',
                  style: GoogleFonts.poppins(
                    fontSize: isMobile ? 16 : 18,
                    color: isDarkMode ? Colors.grey[300] : Colors.grey[700],
                    height: 1.8,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildBreedsContent(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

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
              if (isMobile)
                Column(
                  children: [
                    _buildBreedCard(
                      context,
                      'Glatthaar-Foxterrier',
                      'Der Glatthaar-Foxterrier ist bekannt für sein kurzes, glattes und dichtes Fell. Er ist ein lebhafter, intelligenter und mutiger Hund mit ausgeprägtem Jagdinstinkt.',
                      'assets/images/gh_dog.jpg',
                      [
                        'Kurzes, glattes Fell',
                        'Leichte Pflege',
                        'Elegante Erscheinung',
                        'Aktiv und lebhaft',
                      ],
                      isMobile,
                    ),
                    const SizedBox(height: 24),
                    _buildBreedCard(
                      context,
                      'Drahthaar-Foxterrier',
                      'Der Drahthaar-Foxterrier zeichnet sich durch sein drahtiges, hartes Fell und den charakteristischen Bart aus. Er ist ebenso lebhaft und jagdlich wie sein glatthaariger Verwandter.',
                      'assets/images/drhfoxt.jpg',
                      [
                        'Drahtiges, hartes Fell',
                        'Charakteristischer Bart',
                        'Regelmäßiges Trimmen nötig',
                        'Robuste Erscheinung',
                      ],
                      isMobile,
                    ),
                  ],
                )
              else
                Row(
                  children: [
                    Expanded(
                      child: _buildBreedCard(
                        context,
                        'Glatthaar-Foxterrier',
                        'Der Glatthaar-Foxterrier ist bekannt für sein kurzes, glattes und dichtes Fell. Er ist ein lebhafter, intelligenter und mutiger Hund mit ausgeprägtem Jagdinstinkt.',
                        'assets/images/gh_dog.jpg',
                        [
                          'Kurzes, glattes Fell',
                          'Leichte Pflege',
                          'Elegante Erscheinung',
                          'Aktiv und lebhaft',
                        ],
                        isMobile,
                      ),
                    ),
                    const SizedBox(width: 24),
                    Expanded(
                      child: _buildBreedCard(
                        context,
                        'Drahthaar-Foxterrier',
                        'Der Drahthaar-Foxterrier zeichnet sich durch sein drahtiges, hartes Fell und den charakteristischen Bart aus. Er ist ebenso lebhaft und jagdlich wie sein glatthaariger Verwandter.',
                        'assets/images/drhfoxt.jpg',
                        [
                          'Drahtiges, hartes Fell',
                          'Charakteristischer Bart',
                          'Regelmäßiges Trimmen nötig',
                          'Robuste Erscheinung',
                        ],
                        isMobile,
                      ),
                    ),
                  ],
                ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildBreedCard(
    BuildContext context,
    String name,
    String description,
    String imagePath,
    List<String> features,
    bool isMobile,
  ) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return Card(
      elevation: 8,
      shadowColor: Colors.black.withValues(alpha: 0.15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              ClipRRect(
                borderRadius:
                    const BorderRadius.vertical(top: Radius.circular(16)),
                child: Image.asset(
                  imagePath,
                  height: 300,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      height: 300,
                      color: Theme.of(context)
                          .colorScheme
                          .secondary
                          .withValues(alpha: 0.2),
                      child: Center(
                        child: Icon(
                          Icons.pets,
                          size: 64,
                          color: Theme.of(context).colorScheme.primary,
                        ),
                      ),
                    );
                  },
                ),
              ),
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [Colors.black26, Colors.black12]),
                    color: Theme.of(context).colorScheme.primary,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.3),
                        blurRadius: 8,
                      ),
                    ],
                  ),
                  child: Text(
                    name,
                    style: GoogleFonts.poppins(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  description,
                  style: GoogleFonts.poppins(
                    fontSize: 15,
                    color: isDarkMode ? Colors.grey[300] : Colors.grey[700],
                    height: 1.6,
                  ),
                ),
                const SizedBox(height: 24),
                Text(
                  'Merkmale:',
                  style: GoogleFonts.poppins(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                ),
                const SizedBox(height: 12),
                ...features.map((feature) => Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Row(
                        children: [
                          Icon(
                            Icons.check_circle,
                            size: 20,
                            color: Theme.of(context).colorScheme.tertiary,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              feature,
                              style: GoogleFonts.poppins(
                                fontSize: 14,
                                color: isDarkMode
                                    ? Colors.grey[300]
                                    : Colors.grey[700],
                              ),
                            ),
                          ),
                        ],
                      ),
                    )),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.info_outline),
                    label: const Text('Mehr erfahren'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Theme.of(context).colorScheme.primary,
                      side: BorderSide(
                        color: Theme.of(context).colorScheme.primary,
                        width: 2,
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCharacteristicsSection(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return LayoutBuilder(
      builder: (context, constraints) {
        final isMobile = constraints.maxWidth < 800;
        return Container(
          padding: EdgeInsets.all(isMobile ? 24 : 80),
          color: isDarkMode ? const Color(0xFF121212) : Colors.white,
          child: Container(
            constraints: const BoxConstraints(maxWidth: 1200),
            child: Column(
              children: [
                Text(
                  'Gemeinsame Eigenschaften',
                  style: GoogleFonts.poppins(
                    fontSize: isMobile ? 28 : 40,
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 48),
                Wrap(
                  spacing: 24,
                  runSpacing: 24,
                  alignment: WrapAlignment.center,
                  children: [
                    _buildCharacteristicCard(
                      context,
                      'Temperament',
                      'Lebhaft, mutig und selbstbewusst mit hoher Energie',
                      Icons.favorite,
                      isMobile,
                    ),
                    _buildCharacteristicCard(
                      context,
                      'Intelligenz',
                      'Hochintelligent und lernwillig, braucht mentale Stimulation',
                      Icons.psychology,
                      isMobile,
                    ),
                    _buildCharacteristicCard(
                      context,
                      'Jagdtrieb',
                      'Ausgeprägter Jagdinstinkt, ideal für die Jagd geeignet',
                      Icons.explore,
                      isMobile,
                    ),
                    _buildCharacteristicCard(
                      context,
                      'Familientauglich',
                      'Ausgezeichneter Familienhund bei richtiger Erziehung',
                      Icons.family_restroom,
                      isMobile,
                    ),
                    _buildCharacteristicCard(
                      context,
                      'Aktivität',
                      'Benötigt viel Bewegung und Beschäftigung',
                      Icons.directions_run,
                      isMobile,
                    ),
                    _buildCharacteristicCard(
                      context,
                      'Größe',
                      'Mittelgroß: 38-39 cm Schulterhöhe, 7-8 kg',
                      Icons.straighten,
                      isMobile,
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildCharacteristicCard(
    BuildContext context,
    String title,
    String description,
    IconData icon,
    bool isMobile,
  ) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return SizedBox(
      width: isMobile ? double.infinity : 360,
      child: Card(
        elevation: 4,
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Theme.of(context).colorScheme.primary,
                      Theme.of(context).colorScheme.secondary,
                    ],
                  ),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  icon,
                  color: Colors.white,
                  size: 28,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: GoogleFonts.poppins(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      description,
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        color: isDarkMode ? Colors.grey[400] : Colors.grey[600],
                        height: 1.5,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFooter(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(40),
      color: Theme.of(context).colorScheme.primary,
      child: Column(
        children: [
          Text(
            '© 2025 Deutscher Foxterrier-Verband e.V.',
            style: GoogleFonts.poppins(
              color: Colors.white,
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Mitglied der FCI, VDH und JGHV',
            style: GoogleFonts.poppins(
              color: Theme.of(context).colorScheme.tertiary,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}
