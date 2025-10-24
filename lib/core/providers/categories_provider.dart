import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../database/database_service.dart';
import '../models/category.dart';

// Categories State
class CategoriesState {
  final List<Category> categories;
  final bool isLoading;
  final String? error;

  const CategoriesState({
    this.categories = const [],
    this.isLoading = false,
    this.error,
  });

  CategoriesState copyWith({
    List<Category>? categories,
    bool? isLoading,
    String? error,
  }) {
    return CategoriesState(
      categories: categories ?? this.categories,
      isLoading: isLoading ?? this.isLoading,
      error: error,
    );
  }
}

// Categories Notifier
class CategoriesNotifier extends StateNotifier<CategoriesState> {
  CategoriesNotifier() : super(const CategoriesState()) {
    loadCategories();
  }

  Future<void> loadCategories() async {
    state = state.copyWith(isLoading: true, error: null);
    
    try {
      final categories = DatabaseService.getAllCategories();
      categories.sort((a, b) => a.sortOrder.compareTo(b.sortOrder));
      
      state = state.copyWith(
        categories: categories.where((c) => c.isActive).toList(),
        isLoading: false,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: 'فشل في تحميل التصنيفات: $e',
      );
    }
  }

  Future<void> addCategory(Category category) async {
    try {
      await DatabaseService.addCategory(category);
      await loadCategories();
    } catch (e) {
      state = state.copyWith(error: 'فشل في إضافة التصنيف: $e');
    }
  }

  Future<void> updateCategory(Category category) async {
    try {
      await DatabaseService.updateCategory(category);
      await loadCategories();
    } catch (e) {
      state = state.copyWith(error: 'فشل في تحديث التصنيف: $e');
    }
  }

  Future<void> deleteCategory(String id) async {
    try {
      await DatabaseService.deleteCategory(id);
      await loadCategories();
    } catch (e) {
      state = state.copyWith(error: 'فشل في حذف التصنيف: $e');
    }
  }

  void clearError() {
    state = state.copyWith(error: null);
  }
}

// Providers
final categoriesProvider = StateNotifierProvider<CategoriesNotifier, CategoriesState>(
  (ref) => CategoriesNotifier(),
);

// Computed providers
final categoryByIdProvider = Provider.family<Category?, String>((ref, id) {
  final categories = ref.watch(categoriesProvider).categories;
  try {
    return categories.firstWhere((category) => category.id == id);
  } catch (e) {
    return null;
  }
});

final activeCategoriesProvider = Provider<List<Category>>((ref) {
  final categories = ref.watch(categoriesProvider).categories;
  return categories.where((category) => category.isActive).toList();
});