
import 'package:flutter/material.dart';

class TravelTipsPage extends StatelessWidget {
  const TravelTipsPage({super.key});

  static const Color navyBlue = Color(0xFF0B1730);
  static const Color deepBlue = Color(0xFF172B4D);
  static const Color sunsetOrange = Color(0xFFFF941F);
  static const Color blueGray = Color(0xFFAAB8CC);

  final List<Map<String, dynamic>> tips = const [
    {
      'title': 'Persiapan Perjalanan',
      'subtitle': 'Hal penting sebelum memulai perjalanan',
      'icon': Icons.luggage_rounded,
      'tips': [
        'Tentukan destinasi dan durasi perjalanan.',
        'Buat itinerary agar perjalanan lebih teratur.',
        'Periksa jadwal transportasi dan akomodasi.',
        'Simpan salinan dokumen penting.',
      ],
    },
    {
      'title': 'Dokumen Perjalanan',
      'subtitle': 'Pastikan semua dokumen siap',
      'icon': Icons.description_rounded,
      'tips': [
        'Periksa masa berlaku identitas dan paspor.',
        'Siapkan tiket serta bukti reservasi.',
        'Periksa persyaratan visa jika bepergian ke luar negeri.',
        'Simpan dokumen penting dalam bentuk digital.',
      ],
    },
    {
      'title': 'Budget Travel',
      'subtitle': 'Atur pengeluaran selama liburan',
      'icon': Icons.account_balance_wallet_rounded,
      'tips': [
        'Tentukan anggaran sebelum berangkat.',
        'Pisahkan dana transportasi, penginapan, dan makan.',
        'Siapkan dana darurat.',
        'Catat pengeluaran selama perjalanan.',
      ],
    },
    {
      'title': 'Packing',
      'subtitle': 'Bawa barang sesuai kebutuhan',
      'icon': Icons.backpack_rounded,
      'tips': [
        'Buat daftar barang sebelum mengemas koper.',
        'Sesuaikan pakaian dengan cuaca destinasi.',
        'Bawa obat-obatan pribadi.',
        'Jangan membawa barang secara berlebihan.',
      ],
    },
    {
      'title': 'Keamanan Perjalanan',
      'subtitle': 'Jaga keselamatan dan barang bawaan',
      'icon': Icons.shield_rounded,
      'tips': [
        'Simpan barang berharga di tempat aman.',
        'Hindari membagikan informasi pribadi kepada orang asing.',
        'Kenali nomor darurat di destinasi.',
        'Bagikan rencana perjalanan kepada keluarga.',
      ],
    },
    {
      'title': 'Cek Cuaca',
      'subtitle': 'Kenali kondisi cuaca destinasi',
      'icon': Icons.cloud_rounded,
      'tips': [
        'Periksa prakiraan cuaca sebelum berangkat.',
        'Siapkan payung atau jas hujan jika diperlukan.',
        'Gunakan pakaian sesuai kondisi cuaca.',
        'Perhatikan peringatan cuaca ekstrem.',
      ],
    },
    {
      'title': 'Internet & Komunikasi',
      'subtitle': 'Tetap terhubung selama perjalanan',
      'icon': Icons.wifi_rounded,
      'tips': [
        'Periksa ketersediaan jaringan di destinasi.',
        'Aktifkan roaming atau siapkan SIM lokal jika diperlukan.',
        'Unduh peta untuk penggunaan offline.',
        'Simpan alamat penginapan di ponsel.',
      ],
    },
    {
      'title': 'Kenali Destinasi',
      'subtitle': 'Pelajari tempat yang akan dikunjungi',
      'icon': Icons.explore_rounded,
      'tips': [
        'Pelajari budaya dan kebiasaan masyarakat setempat.',
        'Cari tahu transportasi umum di destinasi.',
        'Kenali aturan dan etika di tempat wisata.',
        'Pelajari beberapa frasa bahasa lokal.',
      ],
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: navyBlue,
      appBar: AppBar(
        backgroundColor: navyBlue,
        foregroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          'Travel Tips',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [deepBlue, Color(0xFF29466D)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(22),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.travel_explore_rounded,
                  color: sunsetOrange,
                  size: 38,
                ),
                SizedBox(height: 14),
                Text(
                  'Travel Smarter, Explore Further!',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 21,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'Temukan berbagai tips praktis untuk membuat perjalananmu lebih nyaman, aman, dan menyenangkan.',
                  style: TextStyle(
                    color: blueGray,
                    fontSize: 13,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 26),
          const Text(
            'Travel Guide Categories',
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 14),
          ...tips.map((item) {
            return Container(
              margin: const EdgeInsets.only(bottom: 12),
              decoration: BoxDecoration(
                color: deepBlue,
                borderRadius: BorderRadius.circular(18),
              ),
              child: ListTile(
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 10,
                ),
                leading: Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: sunsetOrange.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Icon(
                    item['icon'] as IconData,
                    color: sunsetOrange,
                  ),
                ),
                title: Text(
                  item['title'] as String,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                subtitle: Text(
                  item['subtitle'] as String,
                  style: const TextStyle(
                    color: blueGray,
                    fontSize: 12,
                  ),
                ),
                trailing: const Icon(
                  Icons.arrow_forward_ios_rounded,
                  color: blueGray,
                  size: 16,
                ),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => TravelTipDetailPage(
                        title: item['title'] as String,
                        icon: item['icon'] as IconData,
                        tips: List<String>.from(item['tips'] as List),
                      ),
                    ),
                  );
                },
              ),
            );
          }),
        ],
      ),
    );
  }
}

class TravelTipDetailPage extends StatelessWidget {
  final String title;
  final IconData icon;
  final List<String> tips;

  const TravelTipDetailPage({
    super.key,
    required this.title,
    required this.icon,
    required this.tips,
  });

  static const Color navyBlue = Color(0xFF0B1730);
  static const Color deepBlue = Color(0xFF172B4D);
  static const Color sunsetOrange = Color(0xFFFF941F);
  static const Color blueGray = Color(0xFFAAB8CC);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: navyBlue,
      appBar: AppBar(
        backgroundColor: navyBlue,
        foregroundColor: Colors.white,
        title: Text(title),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              color: deepBlue,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              children: [
                Icon(icon, color: sunsetOrange, size: 52),
                const SizedBox(height: 12),
                Text(
                  title,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 21,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Panduan praktis untuk perjalanan yang lebih baik.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: blueGray),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          const Text(
            'Tips yang Perlu Kamu Ketahui',
            style: TextStyle(
              color: Colors.white,
              fontSize: 17,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 14),
          ...tips.asMap().entries.map((entry) {
            return Container(
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: deepBlue,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 30,
                    height: 30,
                    alignment: Alignment.center,
                    decoration: const BoxDecoration(
                      color: sunsetOrange,
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      '${entry.key + 1}',
                      style: const TextStyle(
                        color: navyBlue,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Text(
                      entry.value,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                        height: 1.5,
                      ),
                    ),
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }
}
