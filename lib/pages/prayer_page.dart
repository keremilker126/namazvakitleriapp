import 'package:flutter/material.dart';
import '../services/prayer_service.dart';
import '../models/prayer_model.dart';

class PrayerPage extends StatefulWidget {
  const PrayerPage({super.key});

  @override
  State<PrayerPage> createState() => _PrayerPageState();
}

class _PrayerPageState extends State<PrayerPage> {
  final PrayerService _prayerService = PrayerService();
  PrayerTimes? _prayerTimes;
  String? _selectedCity;

  final List<String> _cities = [
    "Adana","Adıyaman","Afyonkarahisar","Ağrı","Amasya","Ankara","Antalya","Artvin","Aydın",
    "Balıkesir","Bilecik","Bingöl","Bitlis","Bolu","Burdur","Bursa","Çanakkale","Çankırı","Çorum",
    "Denizli","Diyarbakır","Edirne","Elazığ","Erzincan","Erzurum","Eskişehir","Gaziantep","Giresun",
    "Gümüşhane","Hakkari","Hatay","Isparta","Mersin","İstanbul","İzmir","Kahramanmaraş","Karabük",
    "Karaman","Kars","Kastamonu","Kayseri","Kırıkkale","Kırklareli","Kırşehir","Kilis","Kocaeli",
    "Konya","Kütahya","Malatya","Manisa","Mardin","Muğla","Muş","Nevşehir","Niğde","Ordu","Osmaniye",
    "Rize","Sakarya","Samsun","Siirt","Sinop","Sivas","Şanlıurfa","Şırnak","Tekirdağ","Tokat","Trabzon",
    "Tunceli","Uşak","Van","Yalova","Yozgat","Zonguldak","Aksaray","Bayburt","Bartın","Ardahan","Iğdır","Düzce"
  ];

  void _getPrayerTimes() async {
    if (_selectedCity == null) return;
    try {
      final times = await _prayerService.fetchPrayerTimes(_selectedCity!);
      setState(() {
        _prayerTimes = times;
      });
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Hata: $e")),
      );
    }
  }

  Widget _buildPrayerCard() {
    return AnimatedOpacity(
      opacity: _prayerTimes != null ? 1.0 : 0.0,
      duration: const Duration(milliseconds: 500),
      child: Card(
        color: Colors.white.withOpacity(0.95),
        elevation: 12,
        shadowColor: Colors.tealAccent,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            children: [
              _buildRow("İmsak", _prayerTimes!.imsak, Icons.nightlight_round),
              _buildRow("Güneş", _prayerTimes!.gunes, Icons.wb_sunny),
              _buildRow("Öğle", _prayerTimes!.ogle, Icons.sunny),
              _buildRow("İkindi", _prayerTimes!.ikindi, Icons.cloud),
              _buildRow("Akşam", _prayerTimes!.aksam, Icons.brightness_2),
              _buildRow("Yatsı", _prayerTimes!.yatsi, Icons.dark_mode),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRow(String name, String time, IconData icon) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(children: [
            Container(
              decoration: BoxDecoration(
                color: Colors.teal.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              padding: const EdgeInsets.all(8),
              child: Icon(icon, color: Colors.teal, size: 28),
            ),
            const SizedBox(width: 12),
            Text(name,
                style: const TextStyle(
                    fontSize: 22, fontWeight: FontWeight.bold, color: Colors.black87)),
          ]),
          Text(time,
              style: const TextStyle(
                  fontSize: 22, fontWeight: FontWeight.w700, color: Colors.blueAccent)),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: false,
      appBar: AppBar(
        title: const Text("Türkiye Namaz Vakitleri"),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.teal, Colors.greenAccent],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              DropdownButtonFormField<String>(
                style: const TextStyle(color: Colors.black, fontSize: 18),
                dropdownColor: Colors.white,
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.white.withOpacity(0.9),
                  labelText: "Şehir seçin",
                  labelStyle: const TextStyle(color: Colors.black),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                items: _cities
                    .map((city) => DropdownMenuItem(
                          value: city,
                          child: Text(city),
                        ))
                    .toList(),
                onChanged: (val) {
                  setState(() {
                    _selectedCity = val;
                  });
                  _getPrayerTimes();
                },
              ),
              const SizedBox(height: 40),
              _prayerTimes == null
                  ? const Text("Henüz veri yok",
                      style: TextStyle(fontSize: 20, color: Colors.white))
                  : _buildPrayerCard(),
            ],
          ),
        ),
      ),
    );
  }
}
