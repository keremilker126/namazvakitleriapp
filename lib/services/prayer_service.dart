import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/prayer_model.dart';

class PrayerService {
  final String baseUrl = "https://api.aladhan.com/v1/timingsByCity";

  Future<PrayerTimes> fetchPrayerTimes(String city) async {
    final response = await http.get(
      Uri.parse("$baseUrl?city=$city&country=Turkey&method=13"),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return PrayerTimes.fromJson(data);
    } else {
      throw Exception("Namaz vakitleri alınamadı");
    }
  }
}
