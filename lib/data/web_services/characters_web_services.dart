import 'dart:developer';

import 'package:breacking_bad_app/constants/strings.dart';
import 'package:dio/dio.dart';

class CharactersWebServices {
  late Dio dio;

  CharactersWebServices(){
    BaseOptions options = BaseOptions(
      baseUrl: baseUrl,
      receiveDataWhenStatusError: true,
      connectTimeout: const Duration(seconds: 60),
      receiveTimeout: const Duration(seconds: 60)
    );
    dio = Dio(options);
  }

  Future<Map<String, dynamic>> getAllCharacters() async{
    try {
      Response response = await dio.get("character");
      log("webservices: ${response.data.toString()}");
      return response.data;
      
    } catch (e) {
      log("webservices error: ${e.toString()}");
      
       rethrow;
    }
  }
}