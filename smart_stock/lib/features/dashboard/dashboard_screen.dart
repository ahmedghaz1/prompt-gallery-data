import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(title: const Text('SmartStock - لوحة التحكم')),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: GridView.count(
            crossAxisCount: MediaQuery.of(context).size.width > 900 ? 4 : 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            children: [
              _DashCard(
                title: 'المنتجات',
                icon: Icons.inventory_2_rounded,
                color: Colors.blue,
                onTap: () => context.go('/products'),
              ),
              _DashCard(
                title: 'المخزون',
                icon: Icons.warehouse_rounded,
                color: Colors.teal,
                onTap: () {},
              ),
              _DashCard(
                title: 'التقارير',
                icon: Icons.analytics_outlined,
                color: Colors.deepPurple,
                onTap: () {},
              ),
              _DashCard(
                title: 'الإعدادات',
                icon: Icons.settings_rounded,
                color: Colors.orange,
                onTap: () {},
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DashCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;
  const _DashCard({
    required this.title,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0.5,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 48, color: color),
              const SizedBox(height: 8),
              Text(title, style: Theme.of(context).textTheme.titleMedium),
            ],
          ),
        ),
      ),
    );
  }
}
