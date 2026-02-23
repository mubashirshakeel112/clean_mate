import 'package:clean_mate/domain/models/category_model.dart';
import 'package:clean_mate/services/category_service.dart';

class CategoryRepository extends CategoryService {
  final CategoryServiceImpl _categoryServiceImpl = CategoryServiceImpl();

  @override
  Future<List<CategoryModel>> getCategories() async {
    return await _categoryServiceImpl.getCategories();
  }
}
