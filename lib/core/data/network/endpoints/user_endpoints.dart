import '../network_config.dart';
import 'package:YalaEasy/core/data/models/apis/token_info.dart';
import 'package:YalaEasy/core/data/models/common_respons.dart';
import 'package:YalaEasy/core/data/network/network_config.dart';
import 'package:YalaEasy/core/enum/request_type.dart';
import 'package:YalaEasy/core/utilis/network_util.dart';
import 'package:dartz/dartz.dart';

class UserEndpoints{
  // static String login=NetworkConfig.getFullApiUrl('user/login');
  static String login=NetworkConfig.getFullApiUrl('auth/login');
  // static String register = NetworkConfig.getFullApiUrl('User/Register');
  static String register = NetworkConfig.getFullApiUrl('auth/register');
  // static String ForgotPassword = NetworkConfig.getFullApiUrl('User/ForgotPassword');
}
