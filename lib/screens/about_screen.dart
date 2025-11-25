import 'package:flutter/material.dart';
import 'package:foxterrier_web/widgets/footer.dart';
import 'package:google_fonts/google_fonts.dart';

import '../widgets/responsive_nav_bar.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          _buildSliverAppBar(context),
          SliverToBoxAdapter(
            child: Column(
              children: [
                _buildAboutSection(context),
                _buildMissionSection(context),
                _buildMembershipSection(context),
                _buildContactSection(context),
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
                    currentRoute: '/about',
                    heroTag: 'navbar',
                  )
                : null,
            background: Stack(
              fit: StackFit.expand,
              children: [
                Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        Theme.of(context).colorScheme.primary,
                        Theme.of(context).colorScheme.secondary,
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
                    currentRoute: '/about',
                    heroTag: 'navbar',
                  ),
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
                'Über den Verband',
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

  Widget _buildAboutSection(BuildContext context) {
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
                  'Deutscher Foxterrier-Verband e.V.',
                  style: GoogleFonts.poppins(
                    fontSize: isMobile ? 28 : 40,
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 32),
                _buildInfoRow(
                  context,
                  Icons.verified_outlined,
                  'Traditionsreicher Verband',
                  'Der Deutsche Foxterrier-Verband e.V. ist einer der traditionsreichsten Zuchtverbände für Foxterrier in Deutschland und Europa.',
                  isMobile,
                ),
                const SizedBox(height: 24),
                _buildInfoRow(
                  context,
                  Icons.groups,
                  'Starke Gemeinschaft',
                  'Wir vereinen Züchter, Halter und Liebhaber beider Foxterrier-Rassen unter einem Dach und fördern den Austausch und die Zusammenarbeit.',
                  isMobile,
                ),
                const SizedBox(height: 24),
                _buildInfoRow(
                  context,
                  Icons.star_outline,
                  'Qualitätsstandards',
                  'Als Mitglied der FCI, VDH und JGHV stehen wir für höchste Standards in Zucht, Haltung und Ausbildung unserer Hunde.',
                  isMobile,
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildInfoRow(
    BuildContext context,
    IconData icon,
    String title,
    String description,
    bool isMobile,
  ) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 60,
          height: 60,
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(
            icon,
            color: Theme.of(context).colorScheme.primary,
            size: 32,
          ),
        ),
        const SizedBox(width: 20),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: GoogleFonts.poppins(
                  fontSize: isMobile ? 18 : 22,
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                description,
                style: GoogleFonts.poppins(
                  fontSize: isMobile ? 14 : 16,
                  color: isDarkMode ? Colors.grey[300] : Colors.grey[700],
                  height: 1.6,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildMissionSection(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return LayoutBuilder(
      builder: (context, constraints) {
        final isMobile = constraints.maxWidth < 800;
        return Container(
          padding: EdgeInsets.all(isMobile ? 24 : 80),
          color: isDarkMode ? const Color(0xFF1A1A1A) : Colors.grey[50],
          child: Container(
            constraints: const BoxConstraints(maxWidth: 1200),
            child: Column(
              children: [
                Text(
                  'Unsere Mission',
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
                    _buildMissionCard(
                      context,
                      'Zucht',
                      'Förderung einer verantwortungsvollen und gesunden Zucht nach FCI-Standards',
                      Icons.pets,
                      isMobile,
                    ),
                    _buildMissionCard(
                      context,
                      'Bildung',
                      'Aufklärung über artgerechte Haltung, Pflege und Ausbildung',
                      Icons.school,
                      isMobile,
                    ),
                    _buildMissionCard(
                      context,
                      'Vernetzung',
                      'Schaffung einer starken Community für Austausch und Unterstützung',
                      Icons.link,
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

  Widget _buildMissionCard(
    BuildContext context,
    String title,
    String description,
    IconData icon,
    bool isMobile,
  ) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return SizedBox(
      width: isMobile ? double.infinity : 340,
      child: Card(
        elevation: 4,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Theme.of(context).colorScheme.primary,
                      Theme.of(context).colorScheme.secondary,
                    ],
                  ),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  icon,
                  size: 40,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 24),
              Text(
                title,
                style: GoogleFonts.poppins(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).colorScheme.primary,
                ),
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
    );
  }

  Widget _buildMembershipSection(BuildContext context) {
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
                  'Mitgliedschaften',
                  style: GoogleFonts.poppins(
                    fontSize: isMobile ? 28 : 40,
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 48),
                Wrap(
                  spacing: 40,
                  runSpacing: 40,
                  alignment: WrapAlignment.center,
                  children: [
                    _buildMembershipBadge(context, 'FCI',
                        'Fédération Cynologique Internationale'),
                    _buildMembershipBadge(
                        context, 'VDH', 'Verband für das Deutsche Hundewesen'),
                    _buildMembershipBadge(
                        context, 'JGHV', 'Jagdgebrauchshundverband'),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildMembershipBadge(
      BuildContext context, String acronym, String fullName) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return Container(
      width: 200,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: isDarkMode ? const Color(0xFF2A2A2A) : Colors.white,
        border: Border.all(
          color: Theme.of(context).colorScheme.tertiary,
          width: 3,
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              color:
                  Theme.of(context).colorScheme.tertiary.withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                acronym,
                style: GoogleFonts.poppins(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            fullName,
            style: GoogleFonts.poppins(
              fontSize: 10,
              color: isDarkMode ? Colors.grey[400] : Colors.grey[600],
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildContactSection(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return LayoutBuilder(
      builder: (context, constraints) {
        final isMobile = constraints.maxWidth < 800;
        return Container(
          padding: EdgeInsets.all(isMobile ? 24 : 80),
          color: isDarkMode
              ? const Color(0xFF1A1A1A)
              : Theme.of(context).colorScheme.primary.withValues(alpha: 0.05),
          child: Container(
            constraints: const BoxConstraints(maxWidth: 800),
            child: Column(
              children: [
                Icon(
                  Icons.email_outlined,
                  size: 64,
                  color: Theme.of(context).colorScheme.primary,
                ),
                const SizedBox(height: 24),
                Text(
                  'Kontaktieren Sie uns',
                  style: GoogleFonts.poppins(
                    fontSize: isMobile ? 28 : 36,
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),
                Text(
                  'Haben Sie Fragen oder möchten Sie mehr über den Deutschen Foxterrier-Verband erfahren? Wir freuen uns auf Ihre Nachricht!',
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    color: isDarkMode ? Colors.grey[300] : Colors.grey[700],
                    height: 1.6,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 32),
                ElevatedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.send),
                  label: const Text('Nachricht senden'),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 40, vertical: 20),
                  ),
                ),
              ],
            ),
          ),
        );
      },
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
