
import 'dart:convert';

import 'package:birds/bird.dart';
import 'package:http/http.dart' as http;

class BirdApiService {
  // We specify iconic_taxa=Aves (Birds), ensure it has photos, and limit to 30 results
  static const String _url =
      'https://api.inaturalist.org/v1/observations?iconic_taxa=Aves&per_page=30&has_photos=true';

  Future<List<Bird>> fetchBirds() async {
    try {
      final response = await http.get(Uri.parse(_url));

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final List<dynamic> results = data['results'];

        return results.map((json) => Bird.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load bird data: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Network error: $e');
    }
  }
}
