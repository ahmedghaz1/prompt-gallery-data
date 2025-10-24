import '../../../../core/models/category.dart';
import '../repositories/categories_repository.dart';

class UpdateCategory {
  final CategoriesRepository repository;

  UpdateCategory(this.repository);

  Future<void> call(Category category) async {
    return await repository.updateCategory(category);
  }
}