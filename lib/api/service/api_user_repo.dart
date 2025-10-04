import 'package:crud/api/model/api_user_model.dart';
import 'package:crud/api/service/api_user_service.dart';

class ApiUserRepo {
  final ApiUserService _service = ApiUserService();

  Future<List<ApiUserModel>> fetchUsers() => _service.getUsers();
  Future<ApiUserModel> createUser(ApiUserModel user) => _service.addUser(user);
  Future<ApiUserModel> editUser(int id, ApiUserModel user) => _service.updateUser(id, user);
  Future<void> removeUser(int id) => _service.deleteUser(id);
}
