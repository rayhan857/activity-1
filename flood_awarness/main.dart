import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:http/http.dart' as http;
import 'package:url_launcher/url_launcher.dart';

void main() {
  runApp(const FloodGuardApp());
}

class FloodGuardApp extends StatelessWidget {
  const FloodGuardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'FloodGuard',
      theme: ThemeData.dark(),
      home: const FloodHome(),
    );
  }
}

class FloodHome extends StatefulWidget {
  const FloodHome({super.key});

  @override
  State<FloodHome> createState() => _FloodHomeState();
}

class _FloodHomeState extends State<FloodHome> {
  String status = "Checking...";
  double rainfall = 0;
  bool danger = false;

  static const apiKey = "YOUR_OPENWEATHER_API_KEY";

  @override
  void initState() {
    super.initState();
    checkFloodRisk();
  }

  Future<void> checkFloodRisk() async {
    try {
      Position pos = await Geolocator.getCurrentPosition();

      final url =
          "https://api.openweathermap.org/data/2.5/forecast?"
          "lat=${pos.latitude}&lon=${pos.longitude}"
          "&appid=$apiKey&units=metric";

      final response = await http.get(Uri.parse(url));

      final data = jsonDecode(response.body);

      double totalRain = 0;

      for (var item in data["list"]) {
        if (item["rain"] != null) {
          totalRain += (item["rain"]["3h"] ?? 0);
        }
      }

      rainfall = totalRain;

      if (rainfall > 100) {
        danger = true;
        status = "EXTREME FLOOD RISK";
      } else if (rainfall > 50) {
        status = "HIGH FLOOD RISK";
      } else if (rainfall > 20) {
        status = "MODERATE FLOOD RISK";
      } else {
        status = "SAFE";
      }

      setState(() {});
    } catch (e) {
      status = "ERROR";
      setState(() {});
    }
  }

  Future<void> callEmergency() async {
    final Uri phone = Uri.parse("tel:911");

    if (await canLaunchUrl(phone)) {
      await launchUrl(phone);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: danger ? Colors.red : Colors.black,
      appBar: AppBar(
        title: const Text("FloodGuard"),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                danger ? Icons.warning : Icons.water,
                size: 120,
                color: Colors.white,
              ),
              const SizedBox(height: 20),

              Text(
                status,
                style: const TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 20),

              Text(
                "Rainfall Forecast: ${rainfall.toStringAsFixed(1)} mm",
                style: const TextStyle(fontSize: 22),
              ),

              const SizedBox(height: 40),

              ElevatedButton(
                onPressed: checkFloodRisk,
                child: const Text("Refresh"),
              ),

              const SizedBox(height: 20),

              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                ),
                onPressed: () async {
                  bool? confirmed = await showDialog(
                    context: context,
                    builder: (_) => AlertDialog(
                      title: const Text("Emergency Call"),
                      content: const Text(
                        "Call emergency services?"
                      ),
                      actions: [
                        TextButton(
                          onPressed: () =>
                              Navigator.pop(context, false),
                          child: const Text("Cancel"),
                        ),
                        ElevatedButton(
                          onPressed: () =>
                              Navigator.pop(context, true),
                          child: const Text("Call"),
                        ),
                      ],
                    ),
                  );

                  if (confirmed == true) {
                    callEmergency();
                  }
                },
                child: const Text(
                  "CALL EMERGENCY SERVICES"
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}