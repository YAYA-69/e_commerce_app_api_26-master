import 'dart:convert';

import 'package:ecommerce_app_api_26/core/api/end_point.dart';
import 'package:ecommerce_app_api_26/features/auth/data/models/Token_model.dart';
import 'package:ecommerce_app_api_26/features/auth/data/models/erorr_model..dart';
import 'package:http/http.dart' as http;

class AuthApi {
  Future<TokenModel> Login({
    required String email,
    required String password,
  }) async {
    Uri url = Uri.parse(EndPoints.baseurl + EndPoints.login);
    Map<String, dynamic> requestedBody = {
      APiKeys.email: email,
      APiKeys.password: password,
    };
    var response = await http.post(
      url,
      body: jsonEncode(requestedBody),
      headers: {"content-type": "application/json"},
    );
    var json = jsonDecode(response.body);
    if (response.statusCode == 201 || response.statusCode == 200) {
      TokenModel tokenModel = TokenModel.fromJson(json);
      return tokenModel;
    } else {
      ErrorModel eroorModel = ErrorModel.fromJson(json);
      throw Exception(eroorModel.message);
    }
  }

  Future signUp({
    required String name,
    required String email,
    required String password,
  }) async {
    Uri url = Uri.parse(EndPoints.baseurl + EndPoints.SignUp);

    Map<String, dynamic> requestedBody = {
      APiKeys.name: name,
      APiKeys.email: email,
      APiKeys.password: password,
      APiKeys.avatar: "https://picsum.photos/800",
    };

    var response = await http.post(
      url,
      body: jsonEncode(requestedBody),
      headers: {"Content-Type": "application/json"},
    );

    var json = jsonDecode(response.body);

    if (response.statusCode == 201 || response.statusCode == 200) {
      return json;
    } else {
      ErrorModel errorModel = ErrorModel.fromJson(json);
      throw Exception(errorModel.message);
    }
  }
}
