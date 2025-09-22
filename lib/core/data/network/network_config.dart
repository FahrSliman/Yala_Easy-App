import 'package:YalaEasy/ui/shared/utils.dart';

import '../../enum/request_type.dart';
class NetworkConfig {
  static String BASE_API = '/api/';

  static String getFullApiUrl(String api) {
    return BASE_API + api;
  }
static Map<String, String> getHeaders(
      {bool? needAuth = true,
      RequestType? type = RequestType.POST,
      Map<String, String>? extraHeaders = const {}}) {
    return {
      if (needAuth!)
        'token':
            'Bearer ${storage.getToken() ?? ''}',
      if (type != RequestType.GET) 'Content-Type': 'application/json',
      ...extraHeaders!
    };
  }
}
