import 'package:flutter/material.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  // Dummy feed notifikasi, diurutkan dari yang paling baru
  static final List<Map<String, String>> _notifications = [
    {
      'title': 'Roket baru berhasil diluncurkan',
      'subtitle': 'Misi terbaru sukses mencapai orbit.',
      'time': '2 menit lalu',
    },
    {
      'title': 'Update misi eksplorasi Mars',
      'subtitle': 'Tim peneliti merilis data terbaru.',
      'time': '1 jam lalu',
    },
    {
      'title': 'Artikel favoritmu diperbarui',
      'subtitle': 'Ada penambahan informasi pada artikel yang kamu simpan.',
      'time': 'Kemarin',
    },
    {
      'title': 'Selamat datang di SpaceNews Core',
      'subtitle': 'Terima kasih telah mendaftar di aplikasi kami.',
      'time': '3 hari lalu',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B0E1A),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0B0E1A),
        elevation: 0,
        title: const Text(
          'Notifications',
          style: TextStyle(color: Colors.white),
        ),
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: _notifications.length,
        separatorBuilder: (_, __) => const SizedBox(height: 10),
        itemBuilder: (context, index) {
          final item = _notifications[index];
          return Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: const Color(0xFF161B2E),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Row(
              children: [
                const CircleAvatar(
                  backgroundColor: Colors.deepOrangeAccent,
                  child: Icon(Icons.notifications, color: Colors.white),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item['title']!,
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        item['subtitle']!,
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 12,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        item['time']!,
                        style: const TextStyle(
                          color: Colors.white38,
                          fontSize: 11,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
