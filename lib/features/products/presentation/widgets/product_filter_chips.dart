import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/providers/products_provider.dart';
import '../../../../core/providers/categories_provider.dart';

class ProductFilterChips extends ConsumerWidget {
  const ProductFilterChips({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final productsState = ref.watch(productsProvider);
    final categoriesState = ref.watch(categoriesProvider);
    final theme = Theme.of(context);

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          // All Products Chip
          Padding(
            padding: const EdgeInsets.only(right: 8),
            child: FilterChip(
              label: Text(
                'جميع المنتجات',
                style: GoogleFonts.cairo(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
              ),
              selected: productsState.selectedCategoryId == null,
              onSelected: (selected) {
                if (selected) {
                  ref.read(productsProvider.notifier).setSelectedCategory(null);
                }
              },
              backgroundColor: theme.colorScheme.surface,
              selectedColor: theme.primaryColor.withOpacity(0.2),
              checkmarkColor: theme.primaryColor,
            ),
          ),
          
          // Category Chips
          ...categoriesState.categories.map((category) {
            final isSelected = productsState.selectedCategoryId == category.id;
            final productCount = ref.watch(productsByCategoryProvider(category.id)).length;
            
            return Padding(
              padding: const EdgeInsets.only(right: 8),
              child: FilterChip(
                label: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: Color(category.color),
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      category.name,
                      style: GoogleFonts.cairo(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    if (productCount > 0) ...[
                      const SizedBox(width: 4),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: isSelected 
                              ? theme.primaryColor 
                              : theme.colorScheme.onSurface.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          productCount.toString(),
                          style: GoogleFonts.cairo(
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                            color: isSelected 
                                ? Colors.white 
                                : theme.colorScheme.onSurface.withOpacity(0.7),
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
                selected: isSelected,
                onSelected: (selected) {
                  ref.read(productsProvider.notifier).setSelectedCategory(
                    selected ? category.id : null,
                  );
                },
                backgroundColor: theme.colorScheme.surface,
                selectedColor: Color(category.color).withOpacity(0.2),
                checkmarkColor: Color(category.color),
              ),
            );
          }).toList(),
        ],
      ),
    );
  }
}