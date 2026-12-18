import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../models/country.dart';
import '../services/country_api_service.dart';
import 'country_detail_page.dart';

class CountryListPage extends StatefulWidget {
  const CountryListPage({super.key});

  @override
  State<CountryListPage> createState() => _CountryListPageState();
}

class _CountryListPageState extends State<CountryListPage> {
  final CountryApiService _apiService = CountryApiService();

  final TextEditingController _searchController =
  TextEditingController();

  late Future<List<Country>> _countriesFuture;

  String _searchQuery = '';

  static const Color navyBlue = Color(0xFF0B1730);
  static const Color deepBlue = Color(0xFF172B4D);
  static const Color sunsetOrange = Color(0xFFFF941F);
  static const Color white = Color(0xFFFFFFFF);
  static const Color blueGray = Color(0xFFAAB8CC);

  @override
  void initState() {
    super.initState();
    _countriesFuture = _apiService.getCountries();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _reloadCountries() {
    setState(() {
      _countriesFuture = _apiService.getCountries();
    });
  }

  // =========================
  // HERO HEADER
  // =========================

  Widget _buildHeroHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(
        22,
        20,
        22,
        32,
      ),
      decoration: const BoxDecoration(
        color: navyBlue,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(34),
          bottomRight: Radius.circular(34),
        ),
      ),
      child: Stack(
        children: [
          Positioned(
            right: -28,
            top: -35,
            child: Icon(
              Icons.public_rounded,
              size: 175,
              color: Colors.white.withValues(alpha: 0.035),
            ),
          ),

          Positioned(
            right: 35,
            bottom: -12,
            child: Icon(
              Icons.flight_takeoff_rounded,
              size: 80,
              color: sunsetOrange.withValues(alpha: 0.06),
            ),
          ),

          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 46,
                    height: 46,
                    decoration: BoxDecoration(
                      color: sunsetOrange,
                      borderRadius: BorderRadius.circular(15),
                      boxShadow: [
                        BoxShadow(
                          color: sunsetOrange.withValues(alpha: 0.25),
                          blurRadius: 16,
                          offset: const Offset(0, 6),
                        ),
                      ],
                    ),
                    child: const Icon(
                      Icons.public_rounded,
                      color: navyBlue,
                      size: 27,
                    ),
                  ),

                  const SizedBox(width: 12),

                  Text(
                    'World Explorer',
                    style: GoogleFonts.poppins(
                      color: white,
                      fontSize: 19,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 0.1,
                    ),
                  ),

                  const Spacer(),

                  Material(
                    color: Colors.white.withValues(alpha: 0.08),
                    borderRadius: BorderRadius.circular(14),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(14),
                      onTap: _reloadCountries,
                      child: const Padding(
                        padding: EdgeInsets.all(11),
                        child: Icon(
                          Icons.refresh_rounded,
                          color: white,
                          size: 21,
                        ),
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 30),

              Text(
                'EXPLORE THE WORLD',
                style: GoogleFonts.poppins(
                  color: sunsetOrange,
                  fontSize: 10,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 2,
                ),
              ),

              const SizedBox(height: 7),

              Text(
                'Jelajahi Dunia 🌍',
                style: GoogleFonts.poppins(
                  color: white,
                  fontSize: 28,
                  fontWeight: FontWeight.w800,
                  height: 1.15,
                ),
              ),

              const SizedBox(height: 8),

              Text(
                'Temukan informasi menarik dari berbagai negara.',
                style: GoogleFonts.poppins(
                  color: blueGray,
                  fontSize: 13,
                  fontWeight: FontWeight.w400,
                  height: 1.5,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // =========================
  // SEARCH
  // =========================

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        18,
        18,
        18,
        16,
      ),
      child: TextField(
        controller: _searchController,
        onChanged: (value) {
          setState(() {
            _searchQuery = value;
          });
        },
        style: GoogleFonts.poppins(
          color: white,
          fontSize: 13.5,
          fontWeight: FontWeight.w500,
        ),
        cursorColor: sunsetOrange,
        decoration: InputDecoration(
          hintText: 'Cari nama negara...',
          hintStyle: GoogleFonts.poppins(
            color: blueGray.withValues(alpha: 0.65),
            fontSize: 13.5,
          ),
          prefixIcon: const Icon(
            Icons.search_rounded,
            color: sunsetOrange,
            size: 24,
          ),
          suffixIcon: _searchQuery.isNotEmpty
              ? IconButton(
            tooltip: 'Hapus pencarian',
            icon: const Icon(
              Icons.close_rounded,
              color: blueGray,
            ),
            onPressed: () {
              _searchController.clear();

              setState(() {
                _searchQuery = '';
              });
            },
          )
              : null,
          filled: true,
          fillColor: deepBlue,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 18,
            vertical: 17,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(18),
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(18),
            borderSide: BorderSide(
              color: Colors.white.withValues(alpha: 0.06),
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(18),
            borderSide: const BorderSide(
              color: sunsetOrange,
              width: 1.3,
            ),
          ),
        ),
      ),
    );
  }

  // =========================
  // SECTION HEADER
  // =========================

  Widget _buildSectionHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        20,
        0,
        20,
        12,
      ),
      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: sunsetOrange.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(14),
            ),
            child: const Icon(
              Icons.explore_rounded,
              color: sunsetOrange,
              size: 22,
            ),
          ),

          const SizedBox(width: 11),

          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Daftar Negara',
                style: GoogleFonts.poppins(
                  color: white,
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                ),
              ),

              Text(
                'Discover places around the world',
                style: GoogleFonts.poppins(
                  color: blueGray,
                  fontSize: 10.5,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // =========================
  // INFO ICON
  // =========================

  Widget _infoIcon({
    required IconData icon,
  }) {
    return Container(
      width: 27,
      height: 27,
      decoration: BoxDecoration(
        color: sunsetOrange.withValues(alpha: 0.10),
        shape: BoxShape.circle,
      ),
      child: const Icon(
        Icons.public_rounded,
        color: sunsetOrange,
        size: 14,
      ),
    );
  }

  // =========================
  // COUNTRY CARD
  // =========================

  Widget _buildCountryCard(Country country) {
    return Container(
      margin: const EdgeInsets.fromLTRB(
        18,
        5,
        18,
        9,
      ),
      decoration: BoxDecoration(
        color: deepBlue,
        borderRadius: BorderRadius.circular(23),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.06),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.16),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(23),
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) =>
                    CountryDetailPage(
                      country: country,
                    ),
              ),
            );
          },
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Row(
              children: [
                // FLAG
                Container(
                  width: 68,
                  height: 68,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: navyBlue,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: sunsetOrange.withValues(alpha: 0.30),
                      width: 2,
                    ),
                  ),
                  child: Text(
                    country.flag,
                    style: const TextStyle(
                      fontSize: 36,
                    ),
                  ),
                ),

                const SizedBox(width: 14),

                // INFO
                Expanded(
                  child: Column(
                    crossAxisAlignment:
                    CrossAxisAlignment.start,
                    children: [
                      Text(
                        country.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: GoogleFonts.poppins(
                          color: white,
                          fontSize: 16,
                          fontWeight: FontWeight.w800,
                          height: 1.2,
                        ),
                      ),

                      const SizedBox(height: 10),

                      // CAPITAL
                      Row(
                        children: [
                          _infoIcon(
                            icon: Icons.location_city_rounded,
                          ),

                          const SizedBox(width: 7),

                          Expanded(
                            child: Text(
                              country.capital.isEmpty
                                  ? 'Ibu kota tidak tersedia'
                                  : country.capital,
                              maxLines: 1,
                              overflow:
                              TextOverflow.ellipsis,
                              style: GoogleFonts.poppins(
                                color: blueGray,
                                fontSize: 11.5,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 6),

                      // REGION
                      Row(
                        children: [
                          Container(
                            width: 27,
                            height: 27,
                            decoration: BoxDecoration(
                              color: Colors.white
                                  .withValues(alpha: 0.05),
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.public_rounded,
                              color: blueGray,
                              size: 14,
                            ),
                          ),

                          const SizedBox(width: 7),

                          Expanded(
                            child: Text(
                              country.region.isEmpty
                                  ? 'Wilayah tidak tersedia'
                                  : country.region,
                              maxLines: 1,
                              overflow:
                              TextOverflow.ellipsis,
                              style: GoogleFonts.poppins(
                                color: blueGray.withValues(
                                  alpha: 0.75,
                                ),
                                fontSize: 11,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                const SizedBox(width: 8),

                // ARROW
                Container(
                  width: 39,
                  height: 39,
                  decoration: BoxDecoration(
                    color: sunsetOrange.withValues(alpha: 0.12),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.arrow_forward_ios_rounded,
                    color: sunsetOrange,
                    size: 15,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // =========================
  // ERROR STATE
  // =========================

  Widget _buildErrorState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 90,
              height: 90,
              decoration: BoxDecoration(
                color: sunsetOrange.withValues(alpha: 0.10),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.cloud_off_rounded,
                size: 46,
                color: sunsetOrange,
              ),
            ),

            const SizedBox(height: 20),

            Text(
              'Belum berhasil memuat data',
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(
                fontSize: 18,
                fontWeight: FontWeight.w800,
                color: white,
              ),
            ),

            const SizedBox(height: 8),

            Text(
              'Periksa koneksi internet, lalu coba lagi.',
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(
                color: blueGray,
                fontSize: 13,
                height: 1.5,
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton.icon(
              onPressed: _reloadCountries,
              icon: const Icon(
                Icons.refresh_rounded,
              ),
              label: Text(
                'Coba Lagi',
                style: GoogleFonts.poppins(
                  fontWeight: FontWeight.w700,
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: sunsetOrange,
                foregroundColor: navyBlue,
                padding: const EdgeInsets.symmetric(
                  horizontal: 22,
                  vertical: 13,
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
  // EMPTY SEARCH
  // =========================

  Widget _buildEmptySearchState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 90,
              height: 90,
              decoration: BoxDecoration(
                color: sunsetOrange.withValues(alpha: 0.10),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.search_off_rounded,
                size: 46,
                color: sunsetOrange,
              ),
            ),

            const SizedBox(height: 18),

            Text(
              'Negara tidak ditemukan',
              style: GoogleFonts.poppins(
                fontSize: 18,
                fontWeight: FontWeight.w800,
                color: white,
              ),
            ),

            const SizedBox(height: 7),

            Text(
              'Tidak ada negara yang cocok dengan\n'
                  '"$_searchQuery".',
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(
                color: blueGray,
                fontSize: 13,
                height: 1.5,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: navyBlue,

      body: SafeArea(
        child: Column(
          children: [
            // HEADER
            _buildHeroHeader(),

            // SEARCH
            _buildSearchBar(),

            // CONTENT
            Expanded(
              child: FutureBuilder<List<Country>>(
                future: _countriesFuture,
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
                    return _buildErrorState();
                  }

                  final allCountries =
                      snapshot.data ?? [];

                  final countries =
                  allCountries.where((country) {
                    return country.name
                        .toLowerCase()
                        .contains(
                      _searchQuery
                          .trim()
                          .toLowerCase(),
                    );
                  }).toList();

                  if (countries.isEmpty) {
                    return _buildEmptySearchState();
                  }

                  return Column(
                    children: [
                      _buildSectionHeader(),

                      const SizedBox(height: 2),

                      Expanded(
                        child: RefreshIndicator(
                          color: sunsetOrange,
                          backgroundColor: deepBlue,
                          onRefresh: () async {
                            _reloadCountries();
                            await _countriesFuture;
                          },
                          child: ListView.builder(
                            physics:
                            const AlwaysScrollableScrollPhysics(),
                            padding:
                            const EdgeInsets.only(
                              top: 3,
                              bottom: 25,
                            ),
                            itemCount:
                            countries.length,
                            itemBuilder:
                                (context, index) {
                              return _buildCountryCard(
                                countries[index],
                              );
                            },
                          ),
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),

      // FAVORITE
      floatingActionButton:
      FloatingActionButton(
        heroTag: 'favoriteButton',
        backgroundColor: sunsetOrange,
        foregroundColor: navyBlue,
        elevation: 5,
        onPressed: () {
          Navigator.pushNamed(
            context,
            '/favorite',
          );
        },
        child: const Icon(
          Icons.favorite_rounded,
        ),
      ),
    );
  }
}