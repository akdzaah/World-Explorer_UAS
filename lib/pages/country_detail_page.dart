import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../models/country.dart';
import '../services/country_api_service.dart';
import '../services/favorite_service.dart';
import 'city_list_page.dart';
import 'add_destination_page.dart';

class CountryDetailPage extends StatefulWidget {
  final Country country;

  const CountryDetailPage({
    super.key,
    required this.country,
  });

  @override
  State<CountryDetailPage> createState() =>
      _CountryDetailPageState();
}

class _CountryDetailPageState
    extends State<CountryDetailPage> {
  final CountryApiService _apiService =
  CountryApiService();

  final FavoriteService _favoriteService =
  FavoriteService();

  late Future<Country> _detailFuture;

  bool _isFavorite = false;

  static const Color navyBlue =
  Color(0xFF0B1730);

  static const Color deepBlue =
  Color(0xFF172B4D);

  static const Color sunsetOrange =
  Color(0xFFFF941F);

  static const Color white =
  Color(0xFFFFFFFF);

  static const Color blueGray =
  Color(0xFFAAB8CC);

  @override
  void initState() {
    super.initState();

    _detailFuture = _loadDetail();

    _checkFavorite();
  }

  Future<void> _checkFavorite() async {
    if (widget.country.code.isEmpty) {
      return;
    }

    final result =
    await _favoriteService.isFavorite(
      widget.country.code,
    );

    if (!mounted) return;

    setState(() {
      _isFavorite = result;
    });
  }

  Future<void> _toggleFavorite() async {
    if (widget.country.code.isEmpty) {
      return;
    }

    await _favoriteService.toggleFavorite(
      widget.country.code,
    );

    if (!mounted) return;

    setState(() {
      _isFavorite = !_isFavorite;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: deepBlue,
        content: Text(
          _isFavorite
              ? '${widget.country.name} ditambahkan ke favorit'
              : '${widget.country.name} dihapus dari favorit',
          style: GoogleFonts.poppins(
            color: white,
            fontSize: 12.5,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }

  Future<Country> _loadDetail() {
    if (widget.country.code.isEmpty) {
      return Future.value(widget.country);
    }

    return _apiService.getCountryDetail(
      widget.country.code,
    );
  }

  String _formatNumber(num number) {
    final text = number.round().toString();

    return text.replaceAllMapped(
      RegExp(r'\B(?=(\d{3})+(?!\d))'),
          (match) => '.',
    );
  }

  Widget _buildSectionHeader({
    required String eyebrow,
    required String title,
    required IconData icon,
  }) {
    return Padding(
      padding: const EdgeInsets.only(
        bottom: 14,
      ),
      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: sunsetOrange.withValues(
                alpha: 0.11,
              ),
              borderRadius:
              BorderRadius.circular(14),
            ),
            child: Icon(
              icon,
              color: sunsetOrange,
              size: 21,
            ),
          ),

          const SizedBox(width: 11),

          Column(
            crossAxisAlignment:
            CrossAxisAlignment.start,
            children: [
              Text(
                eyebrow,
                style: GoogleFonts.poppins(
                  color: sunsetOrange,
                  fontSize: 9,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 1.5,
                ),
              ),

              const SizedBox(height: 2),

              Text(
                title,
                style: GoogleFonts.poppins(
                  color: white,
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard({
    required IconData icon,
    required String label,
    required String value,
    bool fullWidth = false,
  }) {
    return Container(
      width: fullWidth ? double.infinity : null,
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: deepBlue,
        borderRadius:
        BorderRadius.circular(20),
        border: Border.all(
          color: Colors.white.withValues(
            alpha: 0.06,
          ),
        ),
      ),
      child: Column(
        crossAxisAlignment:
        CrossAxisAlignment.start,
        children: [
          Container(
            width: 35,
            height: 35,
            decoration: BoxDecoration(
              color: sunsetOrange.withValues(
                alpha: 0.10,
              ),
              shape: BoxShape.circle,
            ),
            child: Icon(
              icon,
              color: sunsetOrange,
              size: 18,
            ),
          ),

          const SizedBox(height: 12),

          Text(
            label.toUpperCase(),
            style: GoogleFonts.poppins(
              color: blueGray,
              fontSize: 9,
              fontWeight: FontWeight.w700,
              letterSpacing: 1,
            ),
          ),

          const SizedBox(height: 4),

          Text(
            value,
            maxLines: 2,
            overflow:
            TextOverflow.ellipsis,
            style: GoogleFonts.poppins(
              color: white,
              fontSize: 14,
              fontWeight: FontWeight.w800,
              height: 1.3,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoRow({
    required IconData icon,
    required String title,
    required String value,
  }) {
    return Container(
      margin: const EdgeInsets.only(
        bottom: 10,
      ),
      padding: const EdgeInsets.symmetric(
        horizontal: 15,
        vertical: 13,
      ),
      decoration: BoxDecoration(
        color: deepBlue,
        borderRadius:
        BorderRadius.circular(17),
        border: Border.all(
          color: Colors.white.withValues(
            alpha: 0.05,
          ),
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: Colors.white.withValues(
                alpha: 0.05,
              ),
              borderRadius:
              BorderRadius.circular(11),
            ),
            child: Icon(
              icon,
              color: blueGray,
              size: 18,
            ),
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Column(
              crossAxisAlignment:
              CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.poppins(
                    color: blueGray,
                    fontSize: 9.5,
                    fontWeight: FontWeight.w600,
                  ),
                ),

                const SizedBox(height: 2),

                Text(
                  value,
                  style: GoogleFonts.poppins(
                    color: white,
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    height: 1.3,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHero(Country country) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(
        22,
        24,
        22,
        25,
      ),
      decoration: BoxDecoration(
        color: deepBlue,
        borderRadius:
        BorderRadius.circular(30),
        border: Border.all(
          color: Colors.white.withValues(
            alpha: 0.06,
          ),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(
              alpha: 0.18,
            ),
            blurRadius: 22,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Stack(
        children: [
          Positioned(
            right: -30,
            top: -35,
            child: Icon(
              Icons.public_rounded,
              size: 170,
              color: Colors.white.withValues(
                alpha: 0.025,
              ),
            ),
          ),

          Positioned(
            left: -20,
            bottom: -35,
            child: Icon(
              Icons.flight_takeoff_rounded,
              size: 110,
              color: sunsetOrange.withValues(
                alpha: 0.035,
              ),
            ),
          ),

          Column(
            crossAxisAlignment:
            CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding:
                    const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: sunsetOrange
                          .withValues(
                        alpha: 0.12,
                      ),
                      borderRadius:
                      BorderRadius.circular(
                        30,
                      ),
                    ),
                    child: Row(
                      mainAxisSize:
                      MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.public_rounded,
                          color: sunsetOrange,
                          size: 13,
                        ),
                        const SizedBox(width: 5),
                        Text(
                          country.region.isEmpty
                              ? 'COUNTRY'
                              : country.region
                              .toUpperCase(),
                          style:
                          GoogleFonts.poppins(
                            color:
                            sunsetOrange,
                            fontSize: 8.5,
                            fontWeight:
                            FontWeight.w900,
                            letterSpacing: 1,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const Spacer(),

                  Material(
                    color: _isFavorite
                        ? sunsetOrange
                        : Colors.white
                        .withValues(
                      alpha: 0.08,
                    ),
                    borderRadius:
                    BorderRadius.circular(
                      14,
                    ),
                    child: InkWell(
                      borderRadius:
                      BorderRadius.circular(
                        14,
                      ),
                      onTap:
                      _toggleFavorite,
                      child: Padding(
                        padding:
                        const EdgeInsets.all(
                          11,
                        ),
                        child: Icon(
                          _isFavorite
                              ? Icons
                              .favorite_rounded
                              : Icons
                              .favorite_border_rounded,
                          color: _isFavorite
                              ? navyBlue
                              : white,
                          size: 21,
                        ),
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 25),

              Center(
                child: Container(
                  width: 112,
                  height: 92,
                  alignment:
                  Alignment.center,
                  decoration: BoxDecoration(
                    color: navyBlue,
                    borderRadius:
                    BorderRadius.circular(
                      24,
                    ),
                    border: Border.all(
                      color: sunsetOrange
                          .withValues(
                        alpha: 0.25,
                      ),
                      width: 2,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: sunsetOrange
                            .withValues(
                          alpha: 0.08,
                        ),
                        blurRadius: 20,
                      ),
                    ],
                  ),
                  child: Text(
                    country.flag,
                    style:
                    const TextStyle(
                      fontSize: 60,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              Center(
                child: Text(
                  country.name,
                  textAlign:
                  TextAlign.center,
                  style:
                  GoogleFonts.poppins(
                    color: white,
                    fontSize: 28,
                    fontWeight:
                    FontWeight.w900,
                    height: 1.15,
                  ),
                ),
              ),

              const SizedBox(height: 7),

              Center(
                child: Text(
                  country.capital.isEmpty
                      ? 'Explore this destination'
                      : country.capital,
                  textAlign:
                  TextAlign.center,
                  style:
                  GoogleFonts.poppins(
                    color: blueGray,
                    fontSize: 12.5,
                    fontWeight:
                    FontWeight.w500,
                  ),
                ),
              ),

              if (country.code.isNotEmpty) ...[
                const SizedBox(height: 15),

                Center(
                  child: Container(
                    padding:
                    const EdgeInsets.symmetric(
                      horizontal: 13,
                      vertical: 7,
                    ),
                    decoration:
                    BoxDecoration(
                      color: Colors.white
                          .withValues(
                        alpha: 0.06,
                      ),
                      borderRadius:
                      BorderRadius.circular(
                        30,
                      ),
                    ),
                    child: Text(
                      'ISO • ${country.code.toUpperCase()}',
                      style:
                      GoogleFonts.poppins(
                        color: blueGray,
                        fontSize: 9.5,
                        fontWeight:
                        FontWeight.w700,
                        letterSpacing: 0.8,
                      ),
                    ),
                  ),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildActionButtons(
      Country country,
      ) {
    return Column(
      children: [
        SizedBox(
          width: double.infinity,
          height: 56,
          child: ElevatedButton.icon(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      CityListPage(
                        country: country,
                      ),
                ),
              );
            },
            icon: const Icon(
              Icons.location_city_rounded,
              size: 21,
            ),
            label: Text(
              'Jelajahi Kota',
              style: GoogleFonts.poppins(
                fontSize: 13,
                fontWeight: FontWeight.w800,
              ),
            ),
            style:
            ElevatedButton.styleFrom(
              backgroundColor:
              sunsetOrange,
              foregroundColor:
              navyBlue,
              elevation: 0,
              shape:
              RoundedRectangleBorder(
                borderRadius:
                BorderRadius.circular(
                  18,
                ),
              ),
            ),
          ),
        ),

        const SizedBox(height: 11),

        SizedBox(
          width: double.infinity,
          height: 52,
          child: OutlinedButton.icon(
            onPressed: () async {
              final result =
              await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      AddDestinationPage(
                        initialCountry:
                        country.name,
                      ),
                ),
              );

              if (result == true && mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    backgroundColor: deepBlue,
                    content: Text(
                      'Destinasi berhasil ditambahkan ke Wishlist ✈️',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                );
              }
            },
            icon: const Icon(
              Icons.bookmark_add_rounded,
              size: 20,
            ),
            label: Text(
              'Tambah ke Wishlist',
              style: GoogleFonts.poppins(
                fontSize: 12.5,
                fontWeight: FontWeight.w700,
              ),
            ),
            style:
            OutlinedButton.styleFrom(
              foregroundColor:
              white,
              side: BorderSide(
                color: Colors.white
                    .withValues(
                  alpha: 0.13,
                ),
              ),
              shape:
              RoundedRectangleBorder(
                borderRadius:
                BorderRadius.circular(
                  18,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: navyBlue,

      appBar: AppBar(
        backgroundColor: navyBlue,
        foregroundColor: white,
        elevation: 0,

        title: Text(
          'Country Details',
          style: GoogleFonts.poppins(
            color: white,
            fontSize: 17,
            fontWeight: FontWeight.w800,
          ),
        ),
      ),

      body: FutureBuilder<Country>(
        future: _detailFuture,
        builder: (context, snapshot) {
          final country =
              snapshot.data ?? widget.country;

          final currencies =
          country.currencies.isEmpty
              ? 'Informasi tidak tersedia'
              : country.currencies.join(', ');

          final languages =
          country.languages.isEmpty
              ? 'Informasi tidak tersedia'
              : country.languages.join(', ');

          return ListView(
            physics:
            const BouncingScrollPhysics(),
            padding:
            const EdgeInsets.fromLTRB(
              18,
              8,
              18,
              35,
            ),
            children: [
              _buildHero(country),

              const SizedBox(height: 25),

              _buildSectionHeader(
                eyebrow: 'AT A GLANCE',
                title: 'Quick Facts',
                icon: Icons.insights_rounded,
              ),

              if (snapshot.connectionState ==
                  ConnectionState.waiting)
                Container(
                  margin:
                  const EdgeInsets.only(
                    bottom: 16,
                  ),
                  height: 3,
                  decoration:
                  BoxDecoration(
                    color: deepBlue,
                    borderRadius:
                    BorderRadius.circular(
                      10,
                    ),
                  ),
                  child: Align(
                    alignment:
                    Alignment.centerLeft,
                    child: Container(
                      width: 90,
                      decoration:
                      BoxDecoration(
                        color:
                        sunsetOrange,
                        borderRadius:
                        BorderRadius
                            .circular(
                          10,
                        ),
                      ),
                    ),
                  ),
                ),

              if (snapshot.hasError)
                Container(
                  margin:
                  const EdgeInsets.only(
                    bottom: 16,
                  ),
                  padding:
                  const EdgeInsets.all(
                    15,
                  ),
                  decoration:
                  BoxDecoration(
                    color: const Color(
                      0xFF2A2330,
                    ),
                    borderRadius:
                    BorderRadius.circular(
                      17,
                    ),
                    border: Border.all(
                      color: sunsetOrange
                          .withValues(
                        alpha: 0.18,
                      ),
                    ),
                  ),
                  child: Row(
                    crossAxisAlignment:
                    CrossAxisAlignment
                        .start,
                    children: [
                      const Icon(
                        Icons
                            .cloud_off_rounded,
                        color:
                        sunsetOrange,
                        size: 21,
                      ),
                      const SizedBox(
                        width: 10,
                      ),
                      Expanded(
                        child: Text(
                          'Detail terbaru belum berhasil dimuat. Data yang tersedia tetap ditampilkan.',
                          style:
                          GoogleFonts
                              .poppins(
                            color:
                            blueGray,
                            fontSize: 11.5,
                            height: 1.5,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

              Row(
                children: [
                  Expanded(
                    child:
                    _buildStatCard(
                      icon: Icons
                          .location_city_rounded,
                      label: 'Capital',
                      value: country
                          .capital
                          .isEmpty
                          ? '-'
                          : country.capital,
                    ),
                  ),

                  const SizedBox(width: 10),

                  Expanded(
                    child:
                    _buildStatCard(
                      icon:
                      Icons.public_rounded,
                      label: 'Region',
                      value: country
                          .region
                          .isEmpty
                          ? '-'
                          : country.region,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 10),

              Row(
                children: [
                  Expanded(
                    child:
                    _buildStatCard(
                      icon: Icons
                          .people_alt_rounded,
                      label: 'Population',
                      value: country
                          .population >
                          0
                          ? _formatNumber(
                        country
                            .population,
                      )
                          : '-',
                    ),
                  ),

                  const SizedBox(width: 10),

                  Expanded(
                    child:
                    _buildStatCard(
                      icon:
                      Icons.map_rounded,
                      label: 'Area',
                      value: country.area >
                          0
                          ? '${_formatNumber(country.area)} km²'
                          : '-',
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 27),

              _buildSectionHeader(
                eyebrow: 'MORE DETAILS',
                title: 'Informasi Tambahan',
                icon: Icons.auto_awesome_rounded,
              ),

              _buildInfoRow(
                icon:
                Icons.payments_rounded,
                title: 'Mata Uang',
                value: currencies,
              ),

              _buildInfoRow(
                icon:
                Icons.translate_rounded,
                title: 'Bahasa',
                value: languages,
              ),

              const SizedBox(height: 16),

              _buildActionButtons(
                country,
              ),

              if (snapshot.hasError) ...[
                const SizedBox(height: 10),

                SizedBox(
                  height: 48,
                  child:
                  TextButton.icon(
                    onPressed: () {
                      setState(() {
                        _detailFuture =
                            _loadDetail();
                      });
                    },
                    icon: const Icon(
                      Icons
                          .refresh_rounded,
                      color:
                      sunsetOrange,
                      size: 18,
                    ),
                    label: Text(
                      'Muat Ulang Informasi',
                      style:
                      GoogleFonts
                          .poppins(
                        color:
                        sunsetOrange,
                        fontSize: 11.5,
                        fontWeight:
                        FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              ],
            ],
          );
        },
      ),
    );
  }
}