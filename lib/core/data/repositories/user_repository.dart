import 'dart:convert';

import 'package:dartz/dartz.dart';
import '../../enum/request_type.dart';
import '../../utilis/network_util.dart';
import '../models/apis/token_info.dart';
import '../models/common_respons.dart';
import '../network/endpoints/user_endpoints.dart';
import '../network/network_config.dart';

class UserRepository {
  Future<Either<String, TokenInfo>> login({
    required String email,
    required String password,
  }) async {
    try {
      return NetworkUtil.sendRequest(
        type: RequestType.POST,
        url: UserEndpoints.login,
        body: {
          'email': email,
          'password': password,
        },
        headers: NetworkConfig.getHeaders(
          needAuth: false, //set the extra headers here
        ),
      ).then((response) {
       CommonResponse<dynamic> commonResponse = CommonResponse.fromJson(json.decode(response.body));

if (commonResponse.getStatusCode) {
  Map<String, dynamic> data = commonResponse.getData;
  if (data['status']) {
    return Right(TokenInfo.fromJson(data['client']));
  } else {
    return Left(data['msg'] ?? '');
  }
} else {
  return Left(commonResponse.getMessage ?? '');
}
      });
    } catch (e) {
      return Left(e.toString());
    }
  } //async
  // Future<Either<String, bool>> register({
  //   required String name,
  //   required String password,
  //   required String password_confirmation,
  //   required String email,
  //   // required int age,
  //   // required String photoPath,
  // }) async {
  //   try {
  //     return NetworkUtil.sendMultipartRequest(
  //       type: RequestType.POST,
  //       url: UserEndpoints.register,
  //       fields: {
  //         'name': name,
  //         'password': password,
  //         'password_confirmation': password_confirmation,
  //         // 'Password': password,
  //         'email': email,
  //       },
  //       // files: {"Photo": photoPath},
  //       //headers: NetworkConfig.getHeaders(needAuth: false),
  //     ).then((response) {
  //       CommonResponse<Map<String, dynamic>> commonResponse =
  //           CommonResponse.fromJson(response);

  //       if (commonResponse.getStatus) {
  //         return Right(commonResponse.getStatus);
  //       } else {
  //         return Left(commonResponse.message ?? '');
  //       }
  //     });
  //   } catch (e) {
  //     return Left(e.toString());
  //   }
  // } //async


  
  //  Future<Either<String, String>> forgotPassword({
  //   required String email1,
  // }) async {
  //   try {
  //     return NetworkUtil.sendRequest(
  //       type: RequestType.POST,
  //       url: UserEndpoints.ForgotPassword,
  //       params:{"email1": "$email1"},
  //       headers: NetworkConfig.getHeaders(
  //         needAuth: false, //set the extra headers here
  //       ),
  //     ).then((response) {
  //       CommonResponse<Map<String, dynamic>> commonResponse =
  //           CommonResponse.fromJson(response);

  //       if (commonResponse.getStatus) {
  //         return Right(response.toString());
  //       } else {
  //         return Left(commonResponse.message ?? '');
  //       }
  //     });
  //   } catch (e) {
  //     return Left(e.toString());
  //   }
  // } //async

}