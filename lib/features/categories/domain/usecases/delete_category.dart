import '../repositories/categories_repository.dart';

class DeleteCategory {
  final CategoriesRepository repository;

  DeleteCategory(this.repository);

  Future<void> call(String categoryId) async {
    return await repository.deleteCategory(categoryId);
  }
}