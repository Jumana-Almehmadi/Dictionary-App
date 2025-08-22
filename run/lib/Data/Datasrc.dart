import 'package:flutter/material.dart';
import 'package:dio/dio.dart';

class Datasrc {
  final Dio _dio = Dio();
  Future<Map<String, dynamic>> search(String word) async {
    final response = await _dio.get(
      "https://api.dictionaryapi.dev/api/v2/entries/en/$word",
    );

    final data = (response.data[0]) as Map<String, dynamic>; // take first item

    return data;
  }
}
