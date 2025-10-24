import '../../../../core/models/category.dart';

abstract class CategoriesRepository {
  Future<List<Category>> getCategories();
  Future<Category> getCategoryById(String id);
  Future<void> addCategory(Category category);
  Future<void> updateCategory(Category category);
  Future<void> deleteCategory(String id);
  Future<List<Category>> getParentCategories();
  Future<List<Category>> getChildCategories(String parentId);
}