import 'package:dio/dio.dart';
import 'package:new_flutter_interview/features/auth/domain/entities/login_model.dart';
import 'package:new_flutter_interview/features/auth/domain/entities/user_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../../core/utils/constant/api_url.dart';

const String kAccess = 'access';
const String kRefresh = 'refresh';

class RemoteDatasource {
  final Dio dio = Dio();

  Future<UserModel> login({required String email, required String password}) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final response = await dio.post(
        ApiUrl.loginUrl,
        data: {'email': email, 'password': password}
      );

      if (response.statusCode != 200) {
        throw Exception(response.data['message']);
      }

      final loginModel = LoginModel.fromJson(response.data);

      // store refresh access token
      prefs.setString(kAccess, loginModel.data.accessToken);
      prefs.setString(kRefresh, loginModel.data.refreshToken);

      return getUser();
    } catch (e) {
      throw Exception(e.toString());
    }
  }

  Future<UserModel> getUser() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final response = await dio.get(
        ApiUrl.userUrl,
        options: Options(
          headers: {
            'Authorization': 'Bearer ${prefs.getString(kAccess) ?? ''}',
          },
        )
      );

      if (response.statusCode != 200) {
        throw Exception(response.data['message']);
      }


      return UserModel.fromJson(response.data);
    } catch (e) {
      throw Exception(e.toString());
    }
  }
}