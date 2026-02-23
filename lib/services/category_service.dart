import 'package:clean_mate/domain/models/category_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

abstract class CategoryService {
  Future<List<CategoryModel>> getCategories();
}

class CategoryServiceImpl implements CategoryService {
  @override
  Future<List<CategoryModel>> getCategories() async {
    final snapshot = await FirebaseFirestore.instance
        .collection('categories')
        .orderBy('order')
        .get();
    return snapshot.docs
        .map((doc) => CategoryModel.fromJson(doc.data()))
        .toList();
  }
}
