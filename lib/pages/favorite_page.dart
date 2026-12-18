import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../models/country.dart';
import '../services/country_api_service.dart';
import '../services/favorite_service.dart';
import 'country_detail_page.dart';

class FavoritePage extends StatefulWidget {
  const FavoritePage({super.key});

  @override
  State<FavoritePage> createState() => _FavoritePageState();
}

class _FavoritePageState extends State<FavoritePage> {
  final CountryApiService _apiService = CountryApiService();
  final FavoriteService _favoriteService = FavoriteService();

  List<Country> _favoriteCountries = [];
  bool _isLoading = true;

  static const Color navyBlue = Color(0xFF0B1730);
  static const Color deepBlue = Color(0xFF172B4D);
  static const Color sunsetOrange = Color(0xFFFF941F);
  static const Color white = Color(0xFFFFFFFF);
  static const Color blueGray = Color(0xFFAAB8CC);

  @override
  void initState() {
    super.initState();
    _loadFavorites();
  }

  Future<void> _loadFavorites() async {
    setState(() {
      _isLoading = true;
    });

    try {
      final countries = await _apiService.getCountries();
      final favoriteCodes =
      await _favoriteService.getFavorites();

      final favoriteCountries =
      countries.where((country) {
        return favoriteCodes
            .map((code) => code.toUpperCase())
            .contains(country.code.toUpperCase());
      }).toList();

      if (!mounted) return;

      setState(() {
        _favoriteCountries = favoriteCountries;
        _isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _isLoading = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Gagal memuat negara favorit',
          ),
        ),
      );
    }
  }

  Future<void> _removeFavorite(Country country) async {
    await _favoriteService.removeFavorite(
      country.code,
    );

    if (!mounted) return;

    setState(() {
      _favoriteCountries.removeWhere(
            (item) => item.code == country.code,
      );
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: deepBlue,
        content: Text(
          '${country.name} dihapus dari favorit',
          style: GoogleFonts.poppins(
            color: white,
            fontSize: 12.5,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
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

        title: Column(
          crossAxisAlignment:
          CrossAxisAlignment.start,
          children: [
            Text(
              'FAVORITES',
              style: GoogleFonts.poppins(
                color: sunsetOrange,
                fontSize: 10,
                fontWeight: FontWeight.w900,
                letterSpacing: 1.8,
              ),
            ),

            const SizedBox(height: 2),

            Text(
              'Negara Favorit',
              style: GoogleFonts.poppins(
                color: white,
                fontSize: 20,
                fontWeight: FontWeight.w800,
              ),
            ),
          ],
        ),

        actions: [
          Padding(
            padding: const EdgeInsets.only(
              right: 10,
            ),
            child: Material(
              color: Colors.white.withValues(
                alpha: 0.07,
              ),
              borderRadius:
              BorderRadius.circular(14),
              child: InkWell(
                borderRadius:
                BorderRadius.circular(14),
                onTap: _loadFavorites,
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
          ),
        ],
      ),

      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    if (_isLoading) {
      return const Center(
        child: CircularProgressIndicator(
          color: sunsetOrange,
        ),
      );
    }

    if (_favoriteCountries.isEmpty) {
      return _buildEmptyState();
    }

    return RefreshIndicator(
      color: sunsetOrange,
      backgroundColor: deepBlue,
      onRefresh: _loadFavorites,

      child: ListView.builder(
        padding: const EdgeInsets.only(
          top: 10,
          bottom: 30,
        ),

        itemCount: _favoriteCountries.length,

        itemBuilder: (context, index) {
          final country =
          _favoriteCountries[index];

          return _buildFavoriteCard(
            country,
          );
        },
      ),
    );
  }

  Widget _buildFavoriteCard(
      Country country,
      ) {
    return Container(
      margin: const EdgeInsets.fromLTRB(
        18,
        6,
        18,
        9,
      ),

      decoration: BoxDecoration(
        color: deepBlue,
        borderRadius:
        BorderRadius.circular(23),

        border: Border.all(
          color: Colors.white.withValues(
            alpha: 0.06,
          ),
        ),

        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(
              alpha: 0.16,
            ),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),

      child: Material(
        color: Colors.transparent,

        child: InkWell(
          borderRadius:
          BorderRadius.circular(23),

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
                      color:
                      sunsetOrange.withValues(
                        alpha: 0.30,
                      ),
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

                // COUNTRY INFO
                Expanded(
                  child: Column(
                    crossAxisAlignment:
                    CrossAxisAlignment.start,

                    children: [
                      Text(
                        country.name,
                        maxLines: 1,
                        overflow:
                        TextOverflow.ellipsis,

                        style:
                        GoogleFonts.poppins(
                          color: white,
                          fontSize: 16,
                          fontWeight:
                          FontWeight.w800,
                          height: 1.2,
                        ),
                      ),

                      const SizedBox(height: 10),

                      // CAPITAL
                      Row(
                        children: [
                          Container(
                            width: 27,
                            height: 27,

                            decoration:
                            BoxDecoration(
                              color: sunsetOrange
                                  .withValues(
                                alpha: 0.10,
                              ),
                              shape:
                              BoxShape.circle,
                            ),

                            child: const Icon(
                              Icons
                                  .location_city_rounded,
                              color:
                              sunsetOrange,
                              size: 14,
                            ),
                          ),

                          const SizedBox(
                            width: 7,
                          ),

                          Expanded(
                            child: Text(
                              country.capital
                                  .isEmpty
                                  ? 'Ibu kota tidak tersedia'
                                  : country.capital,

                              maxLines: 1,

                              overflow:
                              TextOverflow
                                  .ellipsis,

                              style:
                              GoogleFonts
                                  .poppins(
                                color: blueGray,
                                fontSize: 11.5,
                                fontWeight:
                                FontWeight.w500,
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

                            decoration:
                            BoxDecoration(
                              color: Colors.white
                                  .withValues(
                                alpha: 0.05,
                              ),
                              shape:
                              BoxShape.circle,
                            ),

                            child: const Icon(
                              Icons.public_rounded,
                              color: blueGray,
                              size: 14,
                            ),
                          ),

                          const SizedBox(
                            width: 7,
                          ),

                          Expanded(
                            child: Text(
                              country.region
                                  .isEmpty
                                  ? 'Wilayah tidak tersedia'
                                  : country.region,

                              maxLines: 1,

                              overflow:
                              TextOverflow
                                  .ellipsis,

                              style:
                              GoogleFonts
                                  .poppins(
                                color: blueGray
                                    .withValues(
                                  alpha: 0.75,
                                ),
                                fontSize: 11,
                                fontWeight:
                                FontWeight.w400,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                const SizedBox(width: 8),

                // REMOVE FAVORITE
                Material(
                  color: Colors.transparent,

                  child: InkWell(
                    borderRadius:
                    BorderRadius.circular(14),

                    onTap: () =>
                        _removeFavorite(
                          country,
                        ),

                    child: Container(
                      width: 40,
                      height: 40,

                      decoration:
                      BoxDecoration(
                        color: sunsetOrange
                            .withValues(
                          alpha: 0.10,
                        ),
                        borderRadius:
                        BorderRadius.circular(
                          14,
                        ),
                      ),

                      child: const Icon(
                        Icons
                            .favorite_rounded,
                        color:
                        sunsetOrange,
                        size: 20,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: 32,
        ),

        child: Column(
          mainAxisAlignment:
          MainAxisAlignment.center,

          children: [
            Container(
              width: 100,
              height: 100,

              decoration: BoxDecoration(
                color: sunsetOrange
                    .withValues(
                  alpha: 0.10,
                ),
                shape: BoxShape.circle,
                border: Border.all(
                  color: sunsetOrange
                      .withValues(
                    alpha: 0.15,
                  ),
                ),
              ),

              child: const Icon(
                Icons.favorite_border_rounded,
                size: 48,
                color: sunsetOrange,
              ),
            ),

            const SizedBox(height: 22),

            Text(
              'Belum ada negara favorit',
              textAlign: TextAlign.center,

              style: GoogleFonts.poppins(
                color: white,
                fontSize: 20,
                fontWeight: FontWeight.w800,
              ),
            ),

            const SizedBox(height: 10),

            Text(
              'Tambahkan negara yang kamu suka ke favorit untuk melihatnya kembali di sini.',
              textAlign: TextAlign.center,

              style: GoogleFonts.poppins(
                color: blueGray,
                fontSize: 13,
                height: 1.6,
              ),
            ),

            const SizedBox(height: 24),

            Container(
              padding:
              const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 11,
              ),

              decoration: BoxDecoration(
                color: deepBlue,
                borderRadius:
                BorderRadius.circular(14),
                border: Border.all(
                  color: Colors.white
                      .withValues(
                    alpha: 0.06,
                  ),
                ),
              ),

              child: Row(
                mainAxisSize:
                MainAxisSize.min,

                children: [
                  const Icon(
                    Icons.explore_rounded,
                    color: sunsetOrange,
                    size: 17,
                  ),

                  const SizedBox(width: 8),

                  Text(
                    'Explore & save your favorites',
                    style:
                    GoogleFonts.poppins(
                      color: blueGray,
                      fontSize: 10.5,
                      fontWeight:
                      FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}