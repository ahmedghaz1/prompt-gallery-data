import 'package:hive/hive.dart';

import '../../../../core/models/category.dart';
import '../../../../core/constants/app_constants.dart';

abstract class CategoriesLocalDataSource {
  Future<List<Category>> getCategories();
  Future<Category> getCategoryById(String id);
  Future<void> addCategory(Category category);
  Future<void> updateCategory(Category category);
  Future<void> deleteCategory(String id);
  Future<List<Category>> getParentCategories();
  Future<List<Category>> getChildCategories(String parentId);
}

class CategoriesLocalDataSourceImpl implements CategoriesLocalDataSource {
  final Box<Category> categoriesBox;

  CategoriesLocalDataSourceImpl(this.categoriesBox);

  @override
  Future<List<Category>> getCategories() async {
    return categoriesBox.values.toList();
  }

  @override
  Future<Category> getCategoryById(String id) async {
    final category = categoriesBox.get(id);
    if (category == null) {
      throw Exception('Category not found');
    }
    return category;
  }

  @override
  Future<void> addCategory(Category category) async {
    await categoriesBox.put(category.id, category);
  }

  @override
  Future<void> updateCategory(Category category) async {
    await categoriesBox.put(category.id, category);
  }

  @override
  Future<void> deleteCategory(String id) async {
    await categoriesBox.delete(id);
  }

  @override
  Future<List<Category>> getParentCategories() async {
    final allCategories = categoriesBox.values.toList();
    return allCategories.where((category) => category.isParent).toList();
  }

  @override
  Future<List<Category>> getChildCategories(String parentId) async {
    final allCategories = categoriesBox.values.toList();
    return allCategories.where((category) => category.parentId == parentId).toList();
  }
}