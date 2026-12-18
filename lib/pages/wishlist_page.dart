import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../services/wishlist_service.dart';
import 'trip_completed_page.dart';
import 'add_destination_page.dart';

class WishlistPage extends StatefulWidget {
  const WishlistPage({super.key});

  @override
  State<WishlistPage> createState() => _WishlistPageState();
}

class _WishlistPageState extends State<WishlistPage> {
  final WishlistService _wishlistService = WishlistService();

  late Future<List<Map<String, dynamic>>> _wishlistFuture;

  static const Color navyBlue = Color(0xFF0B1730);
  static const Color deepBlue = Color(0xFF172B4D);
  static const Color sunsetOrange = Color(0xFFFF941F);
  static const Color blueGray = Color(0xFFAAB8CC);

  @override
  void initState() {
    super.initState();
    _wishlistFuture = _wishlistService.getWishlist();
  }

  void _reloadWishlist() {
    setState(() {
      _wishlistFuture = _wishlistService.getWishlist();
    });
  }

  // =========================
  // UPDATE VISITED
  // =========================

  Future<void> _toggleVisited(
      Map<String, dynamic> item,
      ) async {
    final cityName = item['name']?.toString() ?? '';
    final countryCode = item['countryCode']?.toString() ?? '';
    final countryName = item['countryName']?.toString() ?? '';

    final currentVisited = item['visited'] == true;

    // Jika sudah pernah dikunjungi,
    // batalkan status visited.
    if (currentVisited) {
      await _wishlistService.updateVisited(
        cityName,
        countryCode,
        false,
      );

      _reloadWishlist();
      return;
    }

    // Jika belum dikunjungi,
    // buka halaman Trip Completed.
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => TripCompletedPage(
          cityName: cityName,
          countryCode: countryCode,
          countryName: countryName,
        ),
      ),
    );

    // TripCompletedPage mengembalikan true
    // setelah memory berhasil disimpan.
    if (result == true) {
      _reloadWishlist();
    }
  }


  // =========================
// UPDATE PHOTO
// =========================

  Future<void> _pickPhoto(
      Map<String, dynamic> item,
      ) async {
    final cityName = item['name']?.toString() ?? '';
    final countryCode = item['countryCode']?.toString() ?? '';

    final picker = ImagePicker();

    final XFile? pickedFile = await picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 85,
    );

    if (pickedFile == null) {
      return;
    }

    await _wishlistService.updatePhoto(
      cityName,
      countryCode,
      pickedFile.path,
    );

    _reloadWishlist();
  }

  // =========================
  // DELETE
  // =========================

  Future<void> _deleteWishlist(
      Map<String, dynamic> item,
      ) async {
    final cityName = item['name']?.toString() ?? '';
    final countryCode = item['countryCode']?.toString() ?? '';

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: deepBlue,
          title: const Text(
            'Hapus Destinasi?',
            style: TextStyle(color: Colors.white),
          ),
          content: Text(
            'Hapus $cityName dari wishlist kamu?',
            style: const TextStyle(color: blueGray),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text(
                'Batal',
                style: TextStyle(color: blueGray),
              ),
            ),
            TextButton(
              onPressed: () => Navigator.pop(context, true),
              child: const Text(
                'Hapus',
                style: TextStyle(color: sunsetOrange),
              ),
            ),
          ],
        );
      },
    );

    if (confirmed != true) {
      return;
    }

    await _wishlistService.removeFromWishlistByName(
      cityName,
      countryCode,
    );

    _reloadWishlist();
  }

  // =========================
  // RATING WIDGET
  // =========================



  // =========================
  // WISHLIST CARD
  // =========================

  Widget _buildWishlistCard(
      Map<String, dynamic> item,
      ) {
    final cityName =
        item['name']?.toString() ?? 'Tidak diketahui';

    final countryName =
        item['countryName']?.toString() ?? 'Tidak diketahui';

    final budgetValue = item['budget'];

    final int budget = budgetValue is num
        ? budgetValue.toInt()
        : int.tryParse('$budgetValue') ?? 0;

    final travelDate =
        item['travelDate']?.toString() ?? '';

    final visited = item['visited'] == true;

    final photoPath =
        item['photoPath']?.toString() ?? '';

    final caption =
        item['caption']?.toString() ?? '';

    final hasPhoto =
        photoPath.isNotEmpty &&
            File(photoPath).existsSync();

    final ratingValue = item['rating'];

    final int rating = ratingValue is num
        ? ratingValue.toInt()
        : int.tryParse('$ratingValue') ?? 0;

    return Container(
      margin: const EdgeInsets.fromLTRB(
        14,
        8,
        14,
        10,
      ),
      decoration: BoxDecoration(
        color: deepBlue,
        borderRadius: BorderRadius.circular(25),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.07),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.18),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          16,
          17,
          16,
          19,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // ==========================================
            // HEADER: LABEL + EDIT + DELETE
            // ==========================================
            Row(
              crossAxisAlignment:
              CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment:
                    CrossAxisAlignment.start,
                    children: [
                      Text(
                        visited
                            ? 'TRIP MEMORY'
                            : 'TRAVEL WISHLIST',
                        style: const TextStyle(
                          color: sunsetOrange,
                          fontSize: 9,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 1.5,
                        ),
                      ),

                      const SizedBox(height: 6),

                      Text(
                        cityName,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 23,
                          fontWeight: FontWeight.w800,
                          letterSpacing: -0.4,
                        ),
                      ),

                      const SizedBox(height: 4),

                      Row(
                        children: [
                          const Icon(
                            Icons.location_on_rounded,
                            color: blueGray,
                            size: 13,
                          ),
                          const SizedBox(width: 4),
                          Expanded(
                            child: Text(
                              countryName,
                              style: const TextStyle(
                                color: blueGray,
                                fontSize: 11,
                                fontWeight:
                                FontWeight.w500,
                              ),
                              maxLines: 1,
                              overflow:
                              TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                const SizedBox(width: 10),

                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (visited)
                      _buildActionIcon(
                        icon: Icons.edit_rounded,
                        tooltip: 'Edit Memory',
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => TripCompletedPage(
                                cityName: cityName,
                                countryCode:
                                item['countryCode']?.toString() ?? '',
                                countryName: countryName,
                                initialPhotoPath: photoPath,
                                initialCaption: caption,
                                initialRating: rating,
                              ),
                            ),
                          ).then((result) {
                            if (result == true) {
                              _reloadWishlist();
                            }
                          });
                        },
                      ),

                    const SizedBox(width: 7),

                    _buildActionIcon(
                      icon: Icons.delete_outline_rounded,
                      tooltip: 'Hapus',
                      onPressed: () =>
                          _deleteWishlist(item),
                    ),
                  ],
                ),
              ],
            ),

            const SizedBox(height: 17),

            // ==========================================
            // BUDGET + TANGGAL
            // ==========================================
            Row(
              children: [
                Expanded(
                  child: _buildTravelInfo(
                    icon: Icons
                        .account_balance_wallet_rounded,
                    label: 'PERKIRAAN BUDGET',
                    value: budget > 0
                        ? 'Rp ${_formatBudget(budget)}'
                        : 'Belum diatur',
                  ),
                ),

                const SizedBox(width: 10),

                Expanded(
                  child: _buildTravelInfo(
                    icon: Icons
                        .event_available_rounded,
                    label: 'TANGGAL',
                    value: _formatTravelDate(
                      travelDate,
                    ),
                  ),
                ),
              ],
            ),

            // ==========================================
            // BELUM DIKUNJUNGI
            // ==========================================
            if (!visited) ...[
              const SizedBox(height: 17),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () =>
                      _toggleVisited(item),
                  icon: const Icon(
                    Icons
                        .check_circle_outline_rounded,
                    size: 18,
                  ),
                  label: const Text(
                    'Sudah Dikunjungi',
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor:
                    sunsetOrange,
                    foregroundColor:
                    navyBlue,
                    elevation: 0,
                    padding:
                    const EdgeInsets.symmetric(
                      vertical: 13,
                    ),
                    shape:
                    RoundedRectangleBorder(
                      borderRadius:
                      BorderRadius.circular(
                        15,
                      ),
                    ),
                    textStyle:
                    const TextStyle(
                      fontSize: 12,
                      fontWeight:
                      FontWeight.w800,
                    ),
                  ),
                ),
              ),
            ],

            // ==========================================
            // SUDAH DIKUNJUNGI
            // ==========================================
            if (visited) ...[
              const SizedBox(height: 17),

              // BATalkan sudah dikunjungi
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: () =>
                      _toggleVisited(item),
                  icon: const Icon(
                    Icons
                        .check_circle_outline_rounded,
                    size: 18,
                  ),
                  label: const Text(
                    'Batalkan Sudah Dikunjungi',
                  ),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.white,
                    side: BorderSide(
                      color: Colors.white.withValues(
                        alpha: 0.55,
                      ),
                    ),
                    padding:
                    const EdgeInsets.symmetric(
                      vertical: 12,
                    ),
                    shape:
                    RoundedRectangleBorder(
                      borderRadius:
                      BorderRadius.circular(
                        15,
                      ),
                    ),
                    textStyle:
                    const TextStyle(
                      fontSize: 11.5,
                      fontWeight:
                      FontWeight.w700,
                    ),
                  ),
                ),
              ),

              // ======================================
              // RATING
              // ======================================
              const SizedBox(height: 18),

              Row(
                children: [
                  const Icon(
                    Icons.star_rounded,
                    color: sunsetOrange,
                    size: 20,
                  ),
                  const SizedBox(width: 7),
                  const Text(
                    'Rating Perjalanan',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 6),

              Row(
                children: [
                  ...List.generate(
                    5,
                        (index) {
                      return Padding(
                        padding:
                        const EdgeInsets.only(
                          right: 3,
                        ),
                        child: Icon(
                          index < rating
                              ? Icons.star_rounded
                              : Icons
                              .star_border_rounded,
                          color: index < rating
                              ? sunsetOrange
                              : const Color(
                            0xFF66758D,
                          ),
                          size: 27,
                        ),
                      );
                    },
                  ),
                ],
              ),

              const SizedBox(height: 2),

              Text(
                rating == 0
                    ? 'Belum memberi rating'
                    : '$rating dari 5 bintang',
                style: TextStyle(
                  color: rating == 0
                      ? blueGray
                      : sunsetOrange,
                  fontSize: 10.5,
                  fontWeight: FontWeight.w600,
                ),
              ),

              // ======================================
              // FOTO
              // ======================================
              const SizedBox(height: 18),

              Row(
                children: [
                  const Icon(
                    Icons.camera_alt_rounded,
                    color: sunsetOrange,
                    size: 18,
                  ),
                  const SizedBox(width: 7),
                  const Text(
                    'Travel Memory',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 9),

              if (hasPhoto)
                ClipRRect(
                  borderRadius:
                  BorderRadius.circular(18),
                  child: Image.file(
                    File(photoPath),
                    width: double.infinity,
                    height: 190,
                    fit: BoxFit.cover,
                  ),
                )
              else
                GestureDetector(
                  onTap: () =>
                      _pickPhoto(item),
                  child: Container(
                    width: double.infinity,
                    height: 145,
                    decoration:
                    BoxDecoration(
                      color: const Color(
                        0xFF223858,
                      ),
                      borderRadius:
                      BorderRadius.circular(
                        18,
                      ),
                      border: Border.all(
                        color: sunsetOrange
                            .withValues(
                          alpha: 0.35,
                        ),
                      ),
                    ),
                    child: const Column(
                      mainAxisAlignment:
                      MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons
                              .add_a_photo_rounded,
                          color: sunsetOrange,
                          size: 29,
                        ),
                        SizedBox(height: 8),
                        Text(
                          'Tambahkan Foto',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight:
                            FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

              // ======================================
              // CAPTION
              // ======================================
              if (caption.isNotEmpty) ...[
                const SizedBox(height: 13),

                Container(
                  width: double.infinity,
                  padding:
                  const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 13,
                  ),
                  decoration:
                  BoxDecoration(
                    color: const Color(
                      0xFF223858,
                    ),
                    borderRadius:
                    BorderRadius.circular(16),
                  ),
                  child: Row(
                    crossAxisAlignment:
                    CrossAxisAlignment.start,
                    children: [
                      const Icon(
                        Icons
                            .format_quote_rounded,
                        color: sunsetOrange,
                        size: 21,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          caption,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 11.5,
                            height: 1.5,
                            fontStyle:
                            FontStyle.italic,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildActionIcon({
    required IconData icon,
    required String tooltip,
    required VoidCallback onPressed,
  }) {
    return Material(
      color: const Color(0xFF223858),
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onPressed,
        child: SizedBox(
          width: 34,
          height: 34,
          child: Icon(
            icon,
            color: blueGray,
            size: 18,
          ),
        ),
      ),
    );
  }

  Widget _buildTravelInfo({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 12,
      ),
      decoration: BoxDecoration(
        color: const Color(0xFF223858),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Colors.white.withValues(
            alpha: 0.045,
          ),
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              color: sunsetOrange.withValues(
                alpha: 0.13,
              ),
              borderRadius:
              BorderRadius.circular(11),
            ),
            child: Icon(
              icon,
              color: sunsetOrange,
              size: 18,
            ),
          ),
          const SizedBox(width: 9),
          Expanded(
            child: Column(
              crossAxisAlignment:
              CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  maxLines: 1,
                  overflow:
                  TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: blueGray,
                    fontSize: 7.5,
                    fontWeight:
                    FontWeight.w800,
                    letterSpacing: 0.6,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  value,
                  maxLines: 1,
                  overflow:
                  TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 11,
                    fontWeight:
                    FontWeight.w800,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _formatBudget(int budget) {
    return budget
        .toString()
        .replaceAllMapped(
      RegExp(r'\B(?=(\d{3})+(?!\d))'),
          (match) => '.',
    );
  }

  String _formatTravelDate(String date) {
    if (date.isEmpty) {
      return 'Belum diatur';
    }

    try {
      final parsedDate = DateTime.parse(date);

      const months = [
        'Jan',
        'Feb',
        'Mar',
        'Apr',
        'Mei',
        'Jun',
        'Jul',
        'Agu',
        'Sep',
        'Okt',
        'Nov',
        'Des',
      ];

      return '${parsedDate.day} ${months[parsedDate.month - 1]} '
          '${parsedDate.year}';
    } catch (_) {
      return date;
    }
  }


  // =========================
  // EMPTY STATE
  // =========================

  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(30),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 88,
              height: 88,
              decoration: BoxDecoration(
                color: sunsetOrange.withValues(alpha: 0.12),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.flight_takeoff_rounded,
                color: sunsetOrange,
                size: 42,
              ),
            ),

            const SizedBox(height: 20),

            const Text(
              'Wishlist Masih Kosong',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.white,
                fontSize: 19,
                fontWeight: FontWeight.w700,
              ),
            ),

            const SizedBox(height: 8),

            const Text(
              'Tambahkan kota yang ingin kamu kunjungi '
                  'ke dalam wishlist.',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: blueGray,
                fontSize: 12.5,
                height: 1.5,
              ),
            ),

            const SizedBox(height: 22),

            OutlinedButton.icon(
              onPressed: () {
                Navigator.pop(context);
              },
              icon: const Icon(Icons.explore_rounded),
              label: const Text('Explore Cities'),
              style: OutlinedButton.styleFrom(
                foregroundColor: sunsetOrange,
                side: const BorderSide(
                  color: sunsetOrange,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // =========================
  // BUILD
  // =========================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: navyBlue,

      appBar: AppBar(
        backgroundColor: navyBlue,
        foregroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          'Wishlist Traveling',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w700,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(
              Icons.add_rounded,
              color: Colors.orange,
              size: 28,
            ),
            tooltip: 'Tambah Destinasi',
            onPressed: () async {
              final result = await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const AddDestinationPage(),
                ),
              );

              if (result == true) {
                _reloadWishlist();
              }
            },
          ),
          const SizedBox(width: 8),
        ],
      ),

      body: FutureBuilder<List<Map<String, dynamic>>>(
        future: _wishlistFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState ==
              ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(
                color: sunsetOrange,
              ),
            );
          }

          if (snapshot.hasError) {
            return const Center(
              child: Text(
                'Gagal memuat wishlist.',
                style: TextStyle(
                  color: Colors.white,
                ),
              ),
            );
          }

          final wishlist = snapshot.data ?? [];

          if (wishlist.isEmpty) {
            return _buildEmptyState();
          }

          return RefreshIndicator(
            color: sunsetOrange,
            backgroundColor: deepBlue,
            onRefresh: () async {
              _reloadWishlist();
              await _wishlistFuture;
            },
            child: ListView.builder(
              physics:
              const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.only(
                top: 10,
                bottom: 25,
              ),
              itemCount: wishlist.length,
              itemBuilder: (context, index) {
                return _buildWishlistCard(
                  wishlist[index],
                );
              },
            ),
          );
        },
      ),
    );
  }
}