import '../../../../core/models/category.dart';
import '../../domain/repositories/categories_repository.dart';
import '../datasources/categories_local_datasource.dart';

class CategoriesRepositoryImpl implements CategoriesRepository {
  final CategoriesLocalDataSource localDataSource;

  CategoriesRepositoryImpl(this.localDataSource);

  @override
  Future<List<Category>> getCategories() async {
    return await localDataSource.getCategories();
  }

  @override
  Future<Category> getCategoryById(String id) async {
    return await localDataSource.getCategoryById(id);
  }

  @override
  Future<void> addCategory(Category category) async {
    return await localDataSource.addCategory(category);
  }

  @override
  Future<void> updateCategory(Category category) async {
    return await localDataSource.updateCategory(category);
  }

  @override
  Future<void> deleteCategory(String id) async {
    return await localDataSource.deleteCategory(id);
  }

  @override
  Future<List<Category>> getParentCategories() async {
    return await localDataSource.getParentCategories();
  }

  @override
  Future<List<Category>> getChildCategories(String parentId) async {
    return await localDataSource.getChildCategories(parentId);
  }
}