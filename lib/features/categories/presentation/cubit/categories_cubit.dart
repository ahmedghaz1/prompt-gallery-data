import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/models/category.dart';
import '../../domain/usecases/get_categories.dart';
import '../../domain/usecases/add_category.dart';
import '../../domain/usecases/update_category.dart';
import '../../domain/usecases/delete_category.dart';

part 'categories_state.dart';

class CategoriesCubit extends Cubit<CategoriesState> {
  final GetCategories getCategories;
  final AddCategory addCategory;
  final UpdateCategory updateCategory;
  final DeleteCategory deleteCategory;

  CategoriesCubit({
    required this.getCategories,
    required this.addCategory,
    required this.updateCategory,
    required this.deleteCategory,
  }) : super(CategoriesInitial());

  Future<void> getCategories() async {
    emit(CategoriesLoading());
    
    try {
      final categories = await getCategories();
      emit(CategoriesLoaded(categories: categories));
    } catch (e) {
      emit(CategoriesError(message: e.toString()));
    }
  }

  Future<void> addCategory(Category category) async {
    try {
      await addCategory(category);
      getCategories(); // Refresh the list
    } catch (e) {
      emit(CategoriesError(message: e.toString()));
    }
  }

  Future<void> updateCategory(Category category) async {
    try {
      await updateCategory(category);
      getCategories(); // Refresh the list
    } catch (e) {
      emit(CategoriesError(message: e.toString()));
    }
  }

  Future<void> deleteCategory(String categoryId) async {
    try {
      await deleteCategory(categoryId);
      getCategories(); // Refresh the list
    } catch (e) {
      emit(CategoriesError(message: e.toString()));
    }
  }
}