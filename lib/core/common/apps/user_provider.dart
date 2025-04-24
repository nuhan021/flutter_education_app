import 'package:flutter/cupertino.dart';
import 'package:new_flutter_interview/features/auth/domain/entities/user_model.dart';

class UserProvider extends ChangeNotifier {
  UserModel? _userModel;
  Data get user => _userModel!.data;

  void setUser(UserModel userModel) {
    _userModel = userModel;
    notifyListeners();
  }
}