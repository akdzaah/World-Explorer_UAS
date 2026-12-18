import 'dart:async';

import 'package:flutter/material.dart';

import '../models/city.dart';
import '../models/country.dart';
import '../services/city_api_service.dart';

import 'city_detail_page.dart';

class CityListPage extends StatefulWidget {
  final Country country;

  const CityListPage({
    super.key,
    required this.country,
  });

  @override
  State<CityListPage> createState() => _CityListPageState();
}

class _CityListPageState extends State<CityListPage> {
  final CityApiService _apiService = CityApiService();
  final TextEditingController _searchController = TextEditingController();

  late Future<List<City>> _citiesFuture;

  Timer? _searchTimer;

  bool _isSearching = false;

  @override
  void initState() {
    super.initState();
    _citiesFuture = _loadCities();
  }

  Future<List<City>> _loadCities() {
    return _apiService.getCitiesByCountry(
      widget.country.code,
      limit: 100,
    );
  }

  Future<List<City>> _searchCities(String query) {
    return _apiService.searchCities(
      countryCode: widget.country.code,
      query: query,
    );
  }

  void _onSearchChanged(String value) {
    _searchTimer?.cancel();

    final query = value.trim();

    if (query.isEmpty) {
      setState(() {
        _isSearching = false;
        _citiesFuture = _loadCities();
      });
      return;
    }

    setState(() {
      _isSearching = true;
    });

    _searchTimer = Timer(
      const Duration(milliseconds: 500),
          () {
        if (!mounted) return;

        setState(() {
          _citiesFuture = _searchCities(query);
        });
      },
    );
  }

  Future<void> _reloadCities() async {
    _searchController.clear();

    setState(() {
      _isSearching = false;
      _citiesFuture = _loadCities();
    });
  }

  @override
  void dispose() {
    _searchTimer?.cancel();
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const darkNavy = Color(0xFF0B1730);
    const deepBlue = Color(0xFF172B4D);
    const sunsetOrange = Color(0xFFFF941F);
    const white = Color(0xFFFFFFFF);
    const blueGray = Color(0xFFAAB8CC);

    return Scaffold(
      backgroundColor: darkNavy,
      appBar: AppBar(
        backgroundColor: darkNavy,
        foregroundColor: white,
        elevation: 0,
        title: Text(
          'Kota di ${widget.country.name}',
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            letterSpacing: 0.2,
          ),
        ),
        actions: [
          IconButton(
            onPressed: _reloadCities,
            icon: const Icon(Icons.refresh_rounded),
            tooltip: 'Refresh',
          ),
        ],
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  darkNavy,
                  deepBlue,
                ],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Explore Cities',
                  style: TextStyle(
                    color: white.withValues(alpha: 0.95),
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'Temukan kota menarik di ${widget.country.name}.',
                  style: const TextStyle(
                    color: blueGray,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 18),
                TextField(
                  controller: _searchController,
                  onChanged: _onSearchChanged,
                  style: const TextStyle(
                    color: white,
                    fontSize: 15,
                  ),
                  decoration: InputDecoration(
                    hintText: 'Cari nama kota...',
                    hintStyle: const TextStyle(
                      color: blueGray,
                    ),
                    prefixIcon: const Icon(
                      Icons.search_rounded,
                      color: sunsetOrange,
                    ),
                    suffixIcon: _searchController.text.isNotEmpty
                        ? IconButton(
                      onPressed: () {
                        _searchController.clear();
                        _onSearchChanged('');
                      },
                      icon: const Icon(
                        Icons.close_rounded,
                        color: blueGray,
                      ),
                    )
                        : null,
                    filled: true,
                    fillColor: deepBlue,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 18,
                      vertical: 16,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(18),
                      borderSide: BorderSide(
                        color: white.withValues(alpha: 0.08),
                      ),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(18),
                      borderSide: BorderSide(
                        color: white.withValues(alpha: 0.08),
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(18),
                      borderSide: const BorderSide(
                        color: sunsetOrange,
                        width: 1.5,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: FutureBuilder<List<City>>(
              future: _citiesFuture,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(
                    child: CircularProgressIndicator(
                      color: sunsetOrange,
                    ),
                  );
                }

                if (snapshot.hasError) {
                  return Center(
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.location_off_rounded,
                            size: 64,
                            color: blueGray,
                          ),
                          const SizedBox(height: 16),
                          const Text(
                            'Gagal mengambil data kota',
                            style: TextStyle(
                              color: white,
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 8),
                          Text(
                            '${snapshot.error}',
                            style: const TextStyle(
                              color: blueGray,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 20),
                          ElevatedButton.icon(
                            onPressed: _reloadCities,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: sunsetOrange,
                              foregroundColor: darkNavy,
                            ),
                            icon: const Icon(
                              Icons.refresh_rounded,
                            ),
                            label: const Text('Coba Lagi'),
                          ),
                        ],
                      ),
                    ),
                  );
                }

                final cities = snapshot.data ?? [];

                if (cities.isEmpty) {
                  return Center(
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.location_city_rounded,
                            size: 64,
                            color: blueGray,
                          ),
                          const SizedBox(height: 16),
                          Text(
                            _isSearching
                                ? 'Kota tidak ditemukan'
                                : 'Belum ada data kota',
                            style: const TextStyle(
                              color: white,
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 8),
                          Text(
                            _isSearching
                                ? 'Coba gunakan kata kunci kota yang lain.'
                                : 'Data kota untuk negara ini belum tersedia.',
                            style: const TextStyle(
                              color: blueGray,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                  );
                }

                return RefreshIndicator(
                  color: sunsetOrange,
                  backgroundColor: deepBlue,
                  onRefresh: _reloadCities,
                  child: ListView.builder(
                    padding: const EdgeInsets.fromLTRB(
                      16,
                      18,
                      16,
                      24,
                    ),
                    itemCount: cities.length,
                    itemBuilder: (context, index) {
                      final city = cities[index];

                      return Container(
                        margin: const EdgeInsets.only(bottom: 14),
                        decoration: BoxDecoration(
                          color: deepBlue,
                          borderRadius: BorderRadius.circular(22),
                          border: Border.all(
                            color: white.withValues(alpha: 0.06),
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.15),
                              blurRadius: 16,
                              offset: const Offset(0, 6),
                            ),
                          ],
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(18),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Container(
                                    width: 56,
                                    height: 56,
                                    decoration: BoxDecoration(
                                      gradient: LinearGradient(
                                        colors: [
                                          sunsetOrange.withValues(alpha: 0.20),
                                          sunsetOrange.withValues(alpha: 0.06),
                                        ],
                                        begin: Alignment.topLeft,
                                        end: Alignment.bottomRight,
                                      ),
                                      borderRadius: BorderRadius.circular(18),
                                    ),
                                    child: const Icon(
                                      Icons.location_city_rounded,
                                      color: sunsetOrange,
                                      size: 29,
                                    ),
                                  ),
                                  const SizedBox(width: 14),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        const Text(
                                          'CITY DESTINATION',
                                          style: TextStyle(
                                            color: sunsetOrange,
                                            fontSize: 10,
                                            fontWeight: FontWeight.bold,
                                            letterSpacing: 1.2,
                                          ),
                                        ),
                                        const SizedBox(height: 5),
                                        Text(
                                          city.name,
                                          style: const TextStyle(
                                            color: white,
                                            fontSize: 19,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        const SizedBox(height: 4),
                                        Text(
                                          widget.country.name,
                                          style: const TextStyle(
                                            color: blueGray,
                                            fontSize: 12.5,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 18),
                              SizedBox(
                                width: double.infinity,
                                child: ElevatedButton(
                                  onPressed: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => CityDetailPage(
                                          city: city,
                                          countryName: widget.country.name,
                                        ),
                                      ),
                                    );
                                  },
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: sunsetOrange,
                                    foregroundColor: darkNavy,
                                    elevation: 0,
                                    padding: const EdgeInsets.symmetric(vertical: 13),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(14),
                                    ),
                                  ),
                                  child: const Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        'Explore',
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      SizedBox(width: 6),
                                      Icon(
                                        Icons.arrow_forward_rounded,
                                        size: 18,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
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
