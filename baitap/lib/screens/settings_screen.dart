import 'package:flutter/material.dart';
import '../services/settings_service.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool soundOn = false;
  bool autoSave = false;
  double volume = 0.2;

  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadSettings();
  }

  Future<void> loadSettings() async {
    final sound = await SettingsService.getSound();
    final auto = await SettingsService.getAutoSave();
    final vol = await SettingsService.getVolume();

    setState(() {
      soundOn = sound;
      autoSave = auto;
      volume = vol;
      isLoading = false;
    });
  }

  void updateSound(bool value) async {
    setState(() => soundOn = value);
    await SettingsService.setSound(value);
  }

  void updateAutoSave(bool value) async {
    setState(() => autoSave = value);
    await SettingsService.setAutoSave(value);
  }

  void updateVolume(double value) async {
    setState(() => volume = value);
    await SettingsService.setVolume(value);
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      appBar: AppBar(title: const Text("Cấu hình game đố vui")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            ElevatedButton(
  onPressed: () async {
    await SettingsService.setSound(true);

    final v = await SettingsService.getSound();

    print("CHECK VALUE = $v");
  },
  child: const Text("TEST SAVE"),
),
            // SOUND
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text("Âm thanh"),
                Switch(
                  value: soundOn,
                  onChanged: updateSound,
                ),
              ],
            ),

            // HIGH SCORE (demo)
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Text("Điểm cao nhất"),
                Text(
                  "3500",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ],
            ),

            // AUTO SAVE
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text("Tự động lưu"),
                Switch(
                  value: autoSave,
                  onChanged: updateAutoSave,
                ),
              ],
            ),

            const SizedBox(height: 20),

            const Text("Volume"),

            Slider(
              value: volume,
              onChanged: updateVolume,
              min: 0,
              max: 1,
            ),
          ],
        ),
      ),
    );
  }
}