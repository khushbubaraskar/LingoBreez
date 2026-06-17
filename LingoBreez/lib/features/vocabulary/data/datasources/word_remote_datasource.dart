import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../../../core/error/exceptions.dart';
import '../models/word_model.dart';

abstract class WordRemoteDataSource {
  /// Calls `GET /words` on the Node.js backend and parses the response.
  Future<List<WordModel>> getWords();
}

class WordRemoteDataSourceImpl implements WordRemoteDataSource {
  final http.Client client;
  final String baseUrl;

  WordRemoteDataSourceImpl({
    required this.client,
    // Point this at your deployed backend, or 10.0.2.2 for the Android
    // emulator talking to a backend running on localhost.
    this.baseUrl = 'http://10.0.2.2:3000',
  });

  @override
  Future<List<WordModel>> getWords() async {
    final uri = Uri.parse('$baseUrl/words');
    try {
      final response = await client
          .get(uri, headers: {'Accept': 'application/json'})
          .timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final List<dynamic> body = jsonDecode(response.body) as List<dynamic>;
        return body
            .map((item) => WordModel.fromJson(item as Map<String, dynamic>))
            .toList();
      }
      throw ServerException('Server responded ${response.statusCode}');
    } on http.ClientException {
      throw const NetworkException();
    } on FormatException {
      throw const ServerException('Malformed response from server.');
    }
  }
}
