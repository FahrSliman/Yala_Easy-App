// class CommonResponse<T> {
//   T? data;
//   int? statusCode;
//   String? message;

//   CommonResponse.fromJson(Map<String, dynamic> json) {
//     try {
//       this.statusCode = json['status'];

//       if (statusCode == 200) {
//         this.data = json['response']['client'];
//       } else {
//         if (json['response'] != null &&
//             json['response'] is Map &&
//             json['response']['client'] != null) {
//           this.message = json['response']['msg'];
//           //title can be changed for each api
//         } else {
//           switch (statusCode) {
//             case 400:
//              message= '400 Bad requst';

//               break;

//             case 401:
//             message=  '401 Unauthorized';

//               break;
//             case 404:
//              message= '404 path not exist';

//               break;

//             case 500:
//             message=  '500 Internal server eror';

//               break;
//             case 502:
//             message=  '502 proxy eror';

//               break;
//             case 503:
//              message = '503 server unaviliable';

//               break;
//           }
//         }
//       }
//     } catch (e) {
//       print(e);
//     }
//   }

//   bool get getStatus => statusCode == 200 ? true : false;
// }
class CommonResponse<T> {
  T? data;
  int? statusCode;
  String? message;

  CommonResponse.fromJson(Map<String, dynamic> json) {
    try {
      this.statusCode = json['status'];

      if (statusCode == 200) {
        this.data = json['response'];
      } else {
        if (json['response'] != null &&
            json['response'] is Map &&
            json['response']['client'] != null) {
          this.message = json['response']['msg'];
        } else {
          this.message = json['response'] ?? 'Unexpected error';
        }
      }
    } catch (e) {
      print(e);
    }
  }

  bool get getStatusCode => statusCode == 200 ? true : false;
  T get getData => data as T;
  String get getMessage => message ?? '';
}