import 'package:dio/dio.dart';
import 'package:flutter_charcter/constants/string.dart';

class WebSerives {
  late Dio dio;

  WebSerives() {
    BaseOptions options = BaseOptions(
      baseUrl: baseurl,
      receiveDataWhenStatusError: true,
      connectTimeout: const Duration(seconds: 20),
      receiveTimeout: const Duration(seconds: 20),
    );

    dio = Dio(options);
  }

  Future<List<dynamic>> getAllCharacter() async {
    try {
      Response response = await dio.get("/character");
      (response.data.toString());
      return response.data["results"];
    } catch (e) {
      (e.toString());
      return [];
    }
  }
}
