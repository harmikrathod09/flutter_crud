import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:crud/api/model/api_user_model.dart';

class ApiUserService {
  final String baseUrl = "http://yourapi.com/users";

  Future<List<ApiUserModel>> getUsers() async {
    final response = await http.get(Uri.parse(baseUrl));
    if (response.statusCode == 200) {
      List data = jsonDecode(response.body);
      return data.map((e) => ApiUserModel.fromJson(e)).toList();
    } else {
      throw Exception("Failed to fetch users");
    }
  }

  Future<ApiUserModel> addUser(ApiUserModel user) async {
    final response = await http.post(
      Uri.parse(baseUrl),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode(user.toJson()),
    );
    if (response.statusCode == 201) {
      return ApiUserModel.fromJson(jsonDecode(response.body));
    } else {
      throw Exception("Failed to add user");
    }
  }

  Future<ApiUserModel> updateUser(int id, ApiUserModel user) async {
    final response = await http.put(
      Uri.parse("$baseUrl/$id"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode(user.toJson()),
    );
    if (response.statusCode == 200) {
      return ApiUserModel.fromJson(jsonDecode(response.body));
    } else {
      throw Exception("Failed to update user");
    }
  }

  Future<void> deleteUser(int id) async {
    final response = await http.delete(Uri.parse("$baseUrl/$id"));
    if (response.statusCode != 200) {
      throw Exception("Failed to delete user");
    }
  }
}
