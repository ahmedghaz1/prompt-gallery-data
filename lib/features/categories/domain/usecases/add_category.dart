import '../../../../core/models/category.dart';
import '../repositories/categories_repository.dart';

class AddCategory {
  final CategoriesRepository repository;

  AddCategory(this.repository);

  Future<void> call(Category category) async {
    return await repository.addCategory(category);
  }
}