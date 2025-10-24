import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../../dashboard/presentation/pages/dashboard_page.dart';
import '../../../products/presentation/pages/products_page.dart';
import '../../../categories/presentation/pages/categories_page.dart';
import '../../../analytics/presentation/pages/analytics_page.dart';
import '../../../settings/presentation/pages/settings_page.dart';
import '../widgets/custom_bottom_nav_bar.dart';
import '../widgets/custom_floating_action_button.dart';

final selectedIndexProvider = StateProvider<int>((ref) => 0);

class MainPage extends ConsumerWidget {
  const MainPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedIndex = ref.watch(selectedIndexProvider);

    final pages = [
      const DashboardPage(),
      const ProductsPage(),
      const CategoriesPage(),
      const AnalyticsPage(),
      const SettingsPage(),
    ];

    return Scaffold(
      body: IndexedStack(
        index: selectedIndex,
        children: pages
            .asMap()
            .entries
            .map((entry) => AnimatedSwitcher(
                  duration: const Duration(milliseconds: 300),
                  child: selectedIndex == entry.key
                      ? entry.value
                          .animate()
                          .fadeIn(duration: 300.ms)
                          .slideX(
                            begin: 0.1,
                            duration: 300.ms,
                            curve: Curves.easeOutCubic,
                          )
                      : const SizedBox.shrink(),
                ))
            .toList(),
      ),
      bottomNavigationBar: const CustomBottomNavBar(),
      floatingActionButton: selectedIndex == 1 // Products page
          ? const CustomFloatingActionButton()
          : null,
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    );
  }
}