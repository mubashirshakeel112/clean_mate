import 'package:clean_mate/domain/models/services_model.dart';
import 'package:clean_mate/services/services_service.dart';

class ServicesRepository extends ServicesService {
  final ServicesServiceImpl _servicesService = ServicesServiceImpl();

  @override
  Future<List<ServicesModel>> getServices() async {
    return await _servicesService.getServices();
  }

  @override
  Future<ServicesModel> getServiceById(String id) async {
    return await _servicesService.getServiceById(id);
  }
}
