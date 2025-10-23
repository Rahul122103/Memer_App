import 'package:flutter_memer/model/memes_response.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

abstract class Apis {
  static const String _baseURL = "https://api.imgflip.com";

  static Future<MemeData> getMeme() async {
    var response = await http.get(Uri.parse("$_baseURL/get_memes"));
    if (response.statusCode == 200) {
      final MemeResponse memeResponse = MemeResponse.fromJson(
        jsonDecode(response.body),
      );
      return memeResponse.data;
    } else {
      throw Exception("Failed to load");
    }
  }
}
