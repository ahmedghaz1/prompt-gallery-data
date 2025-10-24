import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../cubit/dashboard_cubit.dart';
import '../widgets/dashboard_stats_card.dart';
import '../widgets/recent_orders_widget.dart';
import '../widgets/low_stock_products_widget.dart';
import '../widgets/sales_chart_widget.dart';
import '../widgets/quick_actions_widget.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage>
    with TickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _initializeAnimations();
    _loadDashboardData();
  }

  void _initializeAnimations() {
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));

    _animationController.forward();
  }

  void _loadDashboardData() {
    context.read<DashboardCubit>().loadDashboardStats();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnimatedBuilder(
        animation: _fadeAnimation,
        builder: (context, child) {
          return Opacity(
            opacity: _fadeAnimation.value,
            child: Transform.translate(
              offset: Offset(0, 20 * (1 - _fadeAnimation.value)),
              child: CustomScrollView(
                slivers: [
                  // App Bar
                  SliverAppBar(
                    expandedHeight: 120.h,
                    floating: false,
                    pinned: true,
                    backgroundColor: Theme.of(context).primaryColor,
                    flexibleSpace: FlexibleSpaceBar(
                      title: Text(
                        'الرئيسية',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20.sp,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      background: Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [
                              Theme.of(context).primaryColor,
                              Theme.of(context).primaryColor.withOpacity(0.8),
                            ],
                          ),
                        ),
                        child: Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              SizedBox(height: 20.h),
                              Icon(
                                Icons.dashboard,
                                size: 40.sp,
                                color: Colors.white.withOpacity(0.9),
                              ),
                              SizedBox(height: 8.h),
                              Text(
                                'مرحباً بك في نظام إدارة المنتجات',
                                style: TextStyle(
                                  color: Colors.white.withOpacity(0.9),
                                  fontSize: 14.sp,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    actions: [
                      IconButton(
                        onPressed: () {
                          // Refresh data
                          _loadDashboardData();
                        },
                        icon: const Icon(Icons.refresh, color: Colors.white),
                      ),
                      IconButton(
                        onPressed: () {
                          // Settings
                          context.go('/settings');
                        },
                        icon: const Icon(Icons.settings, color: Colors.white),
                      ),
                    ],
                  ),

                  // Content
                  SliverPadding(
                    padding: EdgeInsets.all(16.w),
                    sliver: SliverList(
                      delegate: SliverChildListDelegate([
                        // Quick Actions
                        QuickActionsWidget(),
                        
                        SizedBox(height: 24.h),
                        
                        // Stats Cards
                        BlocBuilder<DashboardCubit, DashboardState>(
                          builder: (context, state) {
                            if (state is DashboardLoading) {
                              return _buildLoadingStats();
                            } else if (state is DashboardLoaded) {
                              return _buildStatsGrid(state);
                            } else if (state is DashboardError) {
                              return _buildErrorWidget(state.message);
                            }
                            return const SizedBox.shrink();
                          },
                        ),
                        
                        SizedBox(height: 24.h),
                        
                        // Sales Chart
                        SalesChartWidget(),
                        
                        SizedBox(height: 24.h),
                        
                        // Recent Orders
                        RecentOrdersWidget(),
                        
                        SizedBox(height: 24.h),
                        
                        // Low Stock Products
                        LowStockProductsWidget(),
                        
                        SizedBox(height: 100.h), // Bottom padding
                      ]),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildLoadingStats() {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      crossAxisSpacing: 16.w,
      mainAxisSpacing: 16.h,
      childAspectRatio: 1.5,
      children: List.generate(4, (index) => _buildShimmerCard()),
    );
  }

  Widget _buildShimmerCard() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey[300],
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Center(
        child: CircularProgressIndicator(
          color: Theme.of(context).primaryColor,
        ),
      ),
    );
  }

  Widget _buildStatsGrid(DashboardLoaded state) {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      crossAxisSpacing: 16.w,
      mainAxisSpacing: 16.h,
      childAspectRatio: 1.5,
      children: [
        DashboardStatsCard(
          title: 'إجمالي المنتجات',
          value: state.stats.totalProducts.toString(),
          icon: Icons.inventory_2,
          color: Colors.blue,
          trend: '+12%',
          trendUp: true,
        ),
        DashboardStatsCard(
          title: 'الطلبات اليوم',
          value: state.stats.todayOrders.toString(),
          icon: Icons.shopping_cart,
          color: Colors.green,
          trend: '+8%',
          trendUp: true,
        ),
        DashboardStatsCard(
          title: 'المبيعات اليوم',
          value: '${state.stats.todaySales.toStringAsFixed(0)} د.ع',
          icon: Icons.attach_money,
          color: Colors.orange,
          trend: '+15%',
          trendUp: true,
        ),
        DashboardStatsCard(
          title: 'منتجات قليلة المخزون',
          value: state.stats.lowStockProducts.toString(),
          icon: Icons.warning,
          color: Colors.red,
          trend: '-3%',
          trendUp: false,
        ),
      ],
    );
  }

  Widget _buildErrorWidget(String message) {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Colors.red.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: Colors.red.withOpacity(0.3)),
      ),
      child: Column(
        children: [
          Icon(
            Icons.error_outline,
            color: Colors.red,
            size: 48.sp,
          ),
          SizedBox(height: 16.h),
          Text(
            'حدث خطأ في تحميل البيانات',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              color: Colors.red,
            ),
          ),
          SizedBox(height: 8.h),
          Text(
            message,
            style: Theme.of(context).textTheme.bodyMedium,
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 16.h),
          ElevatedButton(
            onPressed: _loadDashboardData,
            child: const Text('إعادة المحاولة'),
          ),
        ],
      ),
    );
  }
}