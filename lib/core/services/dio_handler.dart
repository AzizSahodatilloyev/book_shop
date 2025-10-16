// import 'package:dio/dio.dart';
// import 'package:project/core/api/api.dart';

// class DioClient {
//   DioClient._internal() {
//     _dio = Dio(
//       BaseOptions(
//         baseUrl: Api.baseUrl,
//         connectTimeout: const Duration(seconds: 60),
//         receiveTimeout: const Duration(seconds: 60),
//         headers: {"Content-Type": "application/json"},
//       ),
//     );
//   }
//   // Example: add an interceptor
//   // _dio.interceptors.add(
//   //   LogInterceptor(request: true, responseBody: true, requestBody: true),
//   // );

//   late final Dio _dio;

//   static final DioClient _instance = DioClient._internal();

//   static Dio get dio => _instance._dio;
// }
