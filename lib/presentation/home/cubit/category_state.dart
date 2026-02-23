import 'package:clean_mate/domain/models/category_model.dart';
import 'package:equatable/equatable.dart';

enum CateegoryStatus { initial, loading, success, failure }

class CategoryState extends Equatable {
  final CateegoryStatus status;
  final List<CategoryModel> categories;
  final String error;

  const CategoryState({
    this.status = CateegoryStatus.initial,
    this.categories = const [],
    this.error = "",
  });

  CategoryState copyWith({
    CateegoryStatus? status,
    List<CategoryModel>? categories,
    String? error,
  }) {
    return CategoryState(
      status: status ?? this.status,
      categories: categories ?? this.categories,
      error: error ?? this.error,
    );
  }

  @override
  List<Object> get props => [status, categories, error];
}
