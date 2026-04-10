class PrayerTimes {
  final String imsak;
  final String gunes;
  final String ogle;
  final String ikindi;
  final String aksam;
  final String yatsi;

  PrayerTimes({
    required this.imsak,
    required this.gunes,
    required this.ogle,
    required this.ikindi,
    required this.aksam,
    required this.yatsi,
  });

  factory PrayerTimes.fromJson(Map<String, dynamic> json) {
    final timings = json['data']['timings'];
    return PrayerTimes(
      imsak: timings['Fajr'],   // İmsak
      gunes: timings['Sunrise'],// Güneş
      ogle: timings['Dhuhr'],   // Öğle
      ikindi: timings['Asr'],   // İkindi
      aksam: timings['Maghrib'],// Akşam
      yatsi: timings['Isha'],   // Yatsı
    );
  }
}
