import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/providers/products_provider.dart';
import '../../../../core/providers/categories_provider.dart';
import '../widgets/product_search_bar.dart';
import '../widgets/product_filter_chips.dart';
import '../widgets/product_grid_view.dart';
import '../widgets/product_list_view.dart';
import 'add_edit_product_page.dart';

enum ProductViewType { grid, list }

final productViewTypeProvider = StateProvider<ProductViewType>((ref) => ProductViewType.grid);

class ProductsPage extends ConsumerWidget {
  const ProductsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final productsState = ref.watch(productsProvider);
    final viewType = ref.watch(productViewTypeProvider);
    final theme = Theme.of(context);

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // App Bar
          SliverAppBar(
            floating: true,
            snap: true,
            backgroundColor: Colors.transparent,
            elevation: 0,
            expandedHeight: 120,
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Color(0xFF2196F3),
                      Color(0xFF1976D2),
                    ],
                  ),
                ),
                child: SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'المنتجات',
                              style: GoogleFonts.cairo(
                                fontSize: 28,
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              '${productsState.products.length} منتج',
                              style: GoogleFonts.cairo(
                                fontSize: 16,
                                color: Colors.white.withOpacity(0.9),
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            // View Type Toggle
                            Container(
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.2),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Row(
                                children: [
                                  _buildViewTypeButton(
                                    context: context,
                                    ref: ref,
                                    icon: Icons.grid_view_rounded,
                                    viewType: ProductViewType.grid,
                                    isSelected: viewType == ProductViewType.grid,
                                  ),
                                  _buildViewTypeButton(
                                    context: context,
                                    ref: ref,
                                    icon: Icons.list_rounded,
                                    viewType: ProductViewType.list,
                                    isSelected: viewType == ProductViewType.list,
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 12),
                            // Sort Button
                            IconButton(
                              onPressed: () => _showSortDialog(context, ref),
                              icon: const Icon(
                                Icons.sort_rounded,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),

          // Search and Filters
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  const ProductSearchBar(),
                  const SizedBox(height: 12),
                  const ProductFilterChips(),
                ],
              ),
            ),
          ),

          // Products Content
          if (productsState.isLoading)
            const SliverFillRemaining(
              child: Center(
                child: CircularProgressIndicator(),
              ),
            )
          else if (productsState.error != null)
            SliverFillRemaining(
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.error_outline_rounded,
                      size: 64,
                      color: theme.colorScheme.error,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      productsState.error!,
                      style: GoogleFonts.cairo(
                        fontSize: 16,
                        color: theme.colorScheme.error,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: () {
                        ref.read(productsProvider.notifier).loadProducts();
                      },
                      child: const Text('إعادة المحاولة'),
                    ),
                  ],
                ),
              ),
            )
          else if (productsState.products.isEmpty)
            SliverFillRemaining(
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.inventory_2_outlined,
                      size: 64,
                      color: theme.colorScheme.onSurface.withOpacity(0.4),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'لا توجد منتجات',
                      style: GoogleFonts.cairo(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: theme.colorScheme.onSurface.withOpacity(0.6),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'ابدأ بإضافة منتجك الأول',
                      style: GoogleFonts.cairo(
                        fontSize: 14,
                        color: theme.colorScheme.onSurface.withOpacity(0.4),
                      ),
                    ),
                    const SizedBox(height: 24),
                    ElevatedButton.icon(
                      onPressed: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (context) => const AddEditProductPage(),
                          ),
                        );
                      },
                      icon: const Icon(Icons.add_rounded),
                      label: const Text('إضافة منتج'),
                    ),
                  ],
                ),
              ),
            )
          else
            // Products List/Grid
            viewType == ProductViewType.grid
                ? const ProductGridView()
                : const ProductListView(),

          // Bottom padding for FAB
          const SliverToBoxAdapter(
            child: SizedBox(height: 100),
          ),
        ],
      ),
    );
  }

  Widget _buildViewTypeButton({
    required BuildContext context,
    required WidgetRef ref,
    required IconData icon,
    required ProductViewType viewType,
    required bool isSelected,
  }) {
    return GestureDetector(
      onTap: () {
        ref.read(productViewTypeProvider.notifier).state = viewType;
      },
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: isSelected ? Colors.white.withOpacity(0.3) : Colors.transparent,
          borderRadius: BorderRadius.circular(6),
        ),
        child: Icon(
          icon,
          color: Colors.white,
          size: 20,
        ),
      ),
    );
  }

  void _showSortDialog(BuildContext context, WidgetRef ref) {
    final productsNotifier = ref.read(productsProvider.notifier);
    final currentState = ref.read(productsProvider);

    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'ترتيب حسب',
              style: GoogleFonts.cairo(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            _buildSortOption(
              context: context,
              title: 'الاسم',
              sortType: ProductSortType.name,
              currentSortType: currentState.sortType,
              isAscending: currentState.sortAscending,
              onTap: () {
                productsNotifier.setSortType(ProductSortType.name);
                Navigator.pop(context);
              },
            ),
            _buildSortOption(
              context: context,
              title: 'السعر',
              sortType: ProductSortType.price,
              currentSortType: currentState.sortType,
              isAscending: currentState.sortAscending,
              onTap: () {
                productsNotifier.setSortType(ProductSortType.price);
                Navigator.pop(context);
              },
            ),
            _buildSortOption(
              context: context,
              title: 'الكمية',
              sortType: ProductSortType.quantity,
              currentSortType: currentState.sortType,
              isAscending: currentState.sortAscending,
              onTap: () {
                productsNotifier.setSortType(ProductSortType.quantity);
                Navigator.pop(context);
              },
            ),
            _buildSortOption(
              context: context,
              title: 'تاريخ الإنشاء',
              sortType: ProductSortType.createdAt,
              currentSortType: currentState.sortType,
              isAscending: currentState.sortAscending,
              onTap: () {
                productsNotifier.setSortType(ProductSortType.createdAt);
                Navigator.pop(context);
              },
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildSortOption({
    required BuildContext context,
    required String title,
    required ProductSortType sortType,
    required ProductSortType currentSortType,
    required bool isAscending,
    required VoidCallback onTap,
  }) {
    final theme = Theme.of(context);
    final isSelected = sortType == currentSortType;

    return ListTile(
      title: Text(
        title,
        style: GoogleFonts.cairo(
          fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
          color: isSelected ? theme.primaryColor : null,
        ),
      ),
      trailing: isSelected
          ? Icon(
              isAscending ? Icons.arrow_upward : Icons.arrow_downward,
              color: theme.primaryColor,
            )
          : null,
      onTap: onTap,
    );
  }
}