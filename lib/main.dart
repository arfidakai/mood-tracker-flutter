import 'package:flutter/material.dart';

void main() {
  runApp(const MoodTrackerApp());
}

class MoodTrackerApp extends StatelessWidget {
  const MoodTrackerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Mood Tracker Mini',
      theme: ThemeData(
        primarySwatch: Colors.indigo,
        useMaterial3: true,
      ),
      home: const MoodHomePage(),
    );
  }
}

class MoodHomePage extends StatefulWidget {
  const MoodHomePage({super.key});

  @override
  State<MoodHomePage> createState() => _MoodHomePageState();
}

class _MoodHomePageState extends State<MoodHomePage> {
  // Daftar pilihan mood
  final List<Map<String, String>> _moodOptions = [
    {'emoji': '😊', 'label': 'Bahagia'},
    {'emoji': '😐', 'label': 'Biasa Aja'},
    {'emoji': '😢', 'label': 'Sedih'},
    {'emoji': '😡', 'label': 'Marah'},
    {'emoji': '😴', 'label': 'Ngantuk'},
  ];

  String _selectedMood = '😊';
  final TextEditingController _noteController = TextEditingController();
  final List<Map<String, String>> _moodHistory = [];

  void _saveMood() {
    if (_noteController.text.trim().isEmpty) return;

    setState(() {
      _moodHistory.insert(0, {
        'mood': _selectedMood,
        'note': _noteController.text,
        'time': DateTime.now().toString().substring(11, 16), // Ambil jam:menit
      });
      _noteController.clear();
    });

    // Kasih feedback visual dikit
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Mood kamu berhasil disimpan!')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('How\'s Your Day? 🌈'),
        centerTitle: true,
        backgroundColor: Colors.indigo.shade100,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Pilih Mood Kamu Sekarang:',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            
            // Row Pilihan Mood
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: _moodOptions.map((mood) {
                final isSelected = _selectedMood == mood['emoji'];
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      _selectedMood = mood['emoji']!;
                    });
                  },
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: isSelected ? Colors.indigo.shade50 : Colors.transparent,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: isSelected ? Colors.indigo : Colors.transparent,
                        width: 2,
                      ),
                    ),
                    child: Text(
                      mood['emoji']!,
                      style: const TextStyle(fontSize: 32),
                    ),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 20),

            // Input Catatan
            TextField(
              controller: _noteController,
              decoration: const InputDecoration(
                labelText: 'Kenapa mood kamu begini?',
                border: OutlineInputBorder(),
                hintText: 'Cerita dikit dong...',
              ),
            ),
            const SizedBox(height: 15),

            // Tombol Simpan
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: _saveMood,
                icon: const Icon(Icons.check),
                label: const Text('Simpan Mood'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.indigo,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                ),
              ),
            ),
            const SizedBox(height: 25),

            const Text(
              'Riwayat Mood Hari Ini:',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),

            // Daftar Riwayat Mood
            Expanded(
              child: _moodHistory.isEmpty
                  ? const Center(child: Text('Belum ada riwayat. Yuk catat!'))
                  : ListView.builder(
                      itemCount: _moodHistory.length,
                      itemBuilder: (context, index) {
                        final item = _moodHistory[index];
                        return Card(
                          margin: const EdgeInsets.symmetric(vertical: 6),
                          child: ListTile(
                            leading: Text(
                              item['mood']!,
                              style: const TextStyle(fontSize: 28),
                            ),
                            title: Text(item['note']!),
                            trailing: Text(
                              item['time']!,
                              style: const TextStyle(color: Colors.grey),
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}