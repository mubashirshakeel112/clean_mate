import 'package:clean_mate/domain/models/services_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

abstract class ServicesService {
  Future<List<ServicesModel>> getServices();
  Future<ServicesModel> getServiceById(String id);
}

class ServicesServiceImpl implements ServicesService {
  @override
  Future<List<ServicesModel>> getServices() async {
    try {
      final response = await FirebaseFirestore.instance
          .collection('services')
          .limit(6)
          .get();
      return response.docs
          .map((doc) => ServicesModel.fromJson(doc.data()))
          .toList();
    } catch (e) {
      throw Exception(e.toString());
    }
  }

  @override
  Future<ServicesModel> getServiceById(String id) async {
    try {
      final response = await FirebaseFirestore.instance
          .collection('services')
          .doc(id)
          .get();
      return ServicesModel.fromJson(response.data()!);
    } catch (e) {
      throw Exception(e.toString());
    }
  }
}
