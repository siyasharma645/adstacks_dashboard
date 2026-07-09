import 'package:flutter/material.dart';
import '../models/dashboard_models.dart';
import '../theme/app_theme.dart';
import '../theme/breakpoints.dart';
import '../widgets/sidebar.dart';
import '../widgets/top_bar.dart';
import '../widgets/rating_banner.dart';
import '../widgets/projects_card.dart';
import '../widgets/creators_card.dart';
import '../widgets/performance_chart.dart';
import '../widgets/mini_calendar.dart';
import '../widgets/celebration_cards.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final screen = Breakpoints.of(context);
    final isMobile = screen == ScreenType.mobile;
    final isDesktop = screen == ScreenType.desktop;

    final content = _MainContent(showRightPanelInline: !isDesktop);

    return Scaffold(
      backgroundColor: AppColors.bg,
      drawer: isMobile ? Drawer(child: Sidebar(isDrawer: true)) : null,
      body: SafeArea(
        child: Row(
          children: [
            if (!isMobile) Sidebar(),
            Expanded(
              child: Padding(
                padding: EdgeInsets.all(isMobile ? 14 : 24),
                child: Builder(builder: (ctx) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      DashboardTopBar(onMenuTap: () => Scaffold.of(ctx).openDrawer()),
                      const SizedBox(height: 20),
                      Expanded(
                        child: SingleChildScrollView(
                          child: isDesktop
                              ? IntrinsicHeight(
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(flex: 7, child: content),
                                const SizedBox(width: 20),
                                SizedBox(width: 280, child: _RightPanel()),
                              ],
                            ),
                          )
                              : content,
                        ),
                      ),
                    ],
                  );
                }),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MainContent extends StatelessWidget {
  final bool showRightPanelInline;
  const _MainContent({required this.showRightPanelInline});

  @override
  Widget build(BuildContext context) {
    final isMobile = Breakpoints.isMobile(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        RatingBanner(),
        const SizedBox(height: 20),
        isMobile
            ? Column(
          children: [
            ProjectsCard(),
            const SizedBox(height: 20),
            CreatorsCard(),
          ],
        )
            : Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(child: ProjectsCard()),
            const SizedBox(width: 20),
            Expanded(child: CreatorsCard()),
          ],
        ),
        const SizedBox(height: 20),
        PerformanceChart(),
        if (showRightPanelInline) ...[
          const SizedBox(height: 20),
          _RightPanel(),
        ],
      ],
    );
  }
}

class _RightPanel extends StatelessWidget {
  const _RightPanel();

  @override
  Widget build(BuildContext context) {
    final isMobile = Breakpoints.isMobile(context);
    final celebrations = isMobile
        ? Row(
      children: [
        Expanded(
          child: CelebrationCard(
            title: 'Today Birthday',
            people: birthdayPeople,
            total: birthdayPeople.length,
            buttonLabel: 'Birthday Wishing',
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: CelebrationCard(
            title: 'Anniversary',
            people: anniversaryPeople,
            total: anniversaryPeople.length,
            buttonLabel: 'Anniversary Wishing',
          ),
        ),
      ],
    )
        : Column(
      children: [
        CelebrationCard(
          title: 'Today Birthday',
          people: birthdayPeople,
          total: birthdayPeople.length,
          buttonLabel: 'Birthday Wishing',
        ),
        const SizedBox(height: 16),
        CelebrationCard(
          title: 'Anniversary',
          people: anniversaryPeople,
          total: anniversaryPeople.length,
          buttonLabel: 'Anniversary Wishing',
        ),
      ],
    );

    return Column(
      children: [
        MiniCalendar(),
        const SizedBox(height: 16),
        celebrations,
      ],
    );
  }
}