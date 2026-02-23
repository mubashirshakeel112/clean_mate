import 'package:bloc/bloc.dart';
import 'package:clean_mate/presentation/home/cubit/category_state.dart';
import 'package:clean_mate/repository/category_repo.dart';

class CategoryCubit extends Cubit<CategoryState> {
  final CategoryRepository categoryRepository;
  CategoryCubit(this.categoryRepository) : super(CategoryState());

  Future<void> fetchCategories() async {
    emit(CategoryState(status: CateegoryStatus.loading));
    try {
      final categories = await categoryRepository.getCategories();
      emit(
        CategoryState(status: CateegoryStatus.success, categories: categories),
      );
    } catch (e) {
      emit(CategoryState(status: CateegoryStatus.failure, error: e.toString()));
      print(e.toString());
    }
  }
}
