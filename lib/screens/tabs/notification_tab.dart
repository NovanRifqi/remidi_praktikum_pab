import 'package:flutter/material.dart';
import '../../theme.dart';

class NotificationTab extends StatelessWidget {
  const NotificationTab({super.key});

  final List<Map<String, dynamic>> _notifications = const [
    {
      'icon': Icons.rocket_launch,
      'color': Color(0xFF1565C0),
      'title': 'Peluncuran SpaceX Falcon 9 Berhasil',
      'body': 'Roket Falcon 9 berhasil mendarat di drone ship setelah membawa 22 satelit Starlink ke orbit.',
      'time': '2 jam lalu',
    },
    {
      'icon': Icons.public,
      'color': Color(0xFF2E7D32),
      'title': 'NASA Temukan Exoplanet Baru',
      'body': 'Teleskop James Webb berhasil mengidentifikasi atmosfer pada planet seukuran Bumi di zona layak huni.',
      'time': '5 jam lalu',
    },
    {
      'icon': Icons.satellite_alt,
      'color': Color(0xFFF57F17),
      'title': 'ISS Terima Kunjungan Kru Baru',
      'body': 'Empat astronaut tiba di Stasiun Luar Angkasa Internasional membawa perlengkapan riset terbaru.',
      'time': '1 hari lalu',
    },
    {
      'icon': Icons.star,
      'color': Color(0xFF6A1B9A),
      'title': 'Artemis III Dijadwalkan 2026',
      'body': 'NASA mengkonfirmasi misi Artemis III yang akan membawa manusia kembali ke Bulan tahun 2026.',
      'time': '2 hari lalu',
    },
    {
      'icon': Icons.science,
      'color': Color(0xFFC62828),
      'title': 'Mars Sample Return Mission Update',
      'body': 'ESA dan NASA merilis update terbaru mengenai misi pengambilan sampel dari Mars yang dijadwalkan 2030.',
      'time': '3 hari lalu',
    },
    {
      'icon': Icons.explore,
      'color': Color(0xFF00838F),
      'title': 'Voyager 1 Kirim Data Baru',
      'body': 'Setelah masalah teknis, Voyager 1 kembali mengirimkan data ilmiah dari luar tata surya kita.',
      'time': '4 hari lalu',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Notifikasi',
                style: TextStyle(
                  color: AppTheme.textPrimary,
                  fontSize: 24,
                  fontWeight: FontWeight.w800,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: AppTheme.goldColor.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: AppTheme.goldColor.withOpacity(0.4)),
                ),
                child: Text(
                  '${_notifications.length} baru',
                  style: const TextStyle(
                    color: AppTheme.goldColor,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Expanded(
            child: ListView.separated(
              itemCount: _notifications.length,
              separatorBuilder: (_, __) => const SizedBox(height: 10),
              itemBuilder: (ctx, i) {
                final notif = _notifications[i];
                return Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppTheme.cardColor,
                    borderRadius: BorderRadius.circular(16),
                    border: i == 0
                        ? Border.all(
                            color: AppTheme.goldColor.withOpacity(0.3),
                            width: 1,
                          )
                        : null,
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          color: (notif['color'] as Color).withOpacity(0.15),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(
                          notif['icon'] as IconData,
                          color: notif['color'] as Color,
                          size: 22,
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: Text(
                                    notif['title'] as String,
                                    style: const TextStyle(
                                      color: AppTheme.textPrimary,
                                      fontWeight: FontWeight.w700,
                                      fontSize: 14,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                if (i == 0)
                                  Container(
                                    width: 8,
                                    height: 8,
                                    decoration: const BoxDecoration(
                                      color: AppTheme.goldColor,
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                              ],
                            ),
                            const SizedBox(height: 6),
                            Text(
                              notif['body'] as String,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                color: AppTheme.textSecondary,
                                fontSize: 13,
                                height: 1.4,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              notif['time'] as String,
                              style: const TextStyle(
                                color: AppTheme.textSecondary,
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
          ),
        ],
      ),
    );
  }
}
