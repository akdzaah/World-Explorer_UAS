
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../models/country.dart';
import '../services/country_api_service.dart';
import 'city_list_page.dart';

class CityCountrySelectionPage extends StatefulWidget {
  const CityCountrySelectionPage({super.key});

  @override
  State<CityCountrySelectionPage> createState() =>
      _CityCountrySelectionPageState();
}

class _CityCountrySelectionPageState
    extends State<CityCountrySelectionPage> {
  static const Color navyBlue = Color(0xFF0B1730);
  static const Color deepBlue = Color(0xFF172B4D);
  static const Color sunsetOrange = Color(0xFFFF941F);
  static const Color blueGray = Color(0xFFAAB8CC);

  final CountryApiService _apiService = CountryApiService();
  final TextEditingController _searchController =
  TextEditingController();

  List<Country> _countries = [];
  bool _isLoading = true;
  String? _errorMessage;
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    _loadCountries();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _loadCountries() async {
    try {
      final countries = await _apiService.getCountries();

      if (!mounted) return;

      setState(() {
        _countries = countries;
        _isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _errorMessage = 'Gagal memuat negara. Periksa koneksi internet.';
        _isLoading = false;
      });
    }
  }

  List<Country> get _filteredCountries {
    if (_searchQuery.trim().isEmpty) {
      return _countries;
    }

    return _countries.where((country) {
      return country.name.toLowerCase().contains(
        _searchQuery.toLowerCase(),
      );
    }).toList();
  }

  void _openCityList(Country country) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => CityListPage(country: country),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final filteredCountries = _filteredCountries;

    return Scaffold(
      backgroundColor: navyBlue,
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),
            Expanded(
              child: _isLoading
                  ? const Center(
                child: CircularProgressIndicator(
                  color: sunsetOrange,
                ),
              )
                  : _errorMessage != null
                  ? _buildError()
                  : _buildContent(filteredCountries),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              IconButton(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(
                  Icons.arrow_back_rounded,
                  color: Colors.white,
                ),
              ),
              const Spacer(),
              const Icon(
                Icons.travel_explore_rounded,
                color: sunsetOrange,
                size: 25,
              ),
            ],
          ),
          const SizedBox(height: 14),
          Text(
            'CHOOSE YOUR DESTINATION',
            style: GoogleFonts.poppins(
              color: sunsetOrange,
              fontSize: 11,
              fontWeight: FontWeight.w700,
              letterSpacing: 2,
            ),
          ),
          const SizedBox(height: 7),
          Text(
            'Explore Cities',
            style: GoogleFonts.poppins(
              color: Colors.white,
              fontSize: 27,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            'Pilih negara dan temukan kota-kota menarik di dalamnya.',
            style: GoogleFonts.poppins(
              color: blueGray,
              fontSize: 12,
            ),
          ),
          const SizedBox(height: 20),
          TextField(
            controller: _searchController,
            onChanged: (value) {
              setState(() {
                _searchQuery = value;
              });
            },
            style: GoogleFonts.poppins(
              color: Colors.white,
              fontSize: 13,
            ),
            decoration: InputDecoration(
              hintText: 'Cari negara...',
              hintStyle: GoogleFonts.poppins(
                color: blueGray,
                fontSize: 13,
              ),
              prefixIcon: const Icon(
                Icons.search_rounded,
                color: sunsetOrange,
              ),
              filled: true,
              fillColor: deepBlue,
              contentPadding: const EdgeInsets.symmetric(
                vertical: 15,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: BorderSide.none,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContent(List<Country> countries) {
    if (countries.isEmpty) {
      return Center(
        child: Text(
          'Negara tidak ditemukan.',
          style: GoogleFonts.poppins(color: blueGray),
        ),
      );
    }

    return GridView.builder(
      padding: const EdgeInsets.fromLTRB(20, 5, 20, 24),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 13,
        mainAxisSpacing: 13,
        childAspectRatio: 0.92,
      ),
      itemCount: countries.length,
      itemBuilder: (context, index) {
        final country = countries[index];

        return _buildCountryCard(country);
      },
    );
  }

  Widget _buildCountryCard(Country country) {
    return InkWell(
      onTap: () => _openCityList(country),
      borderRadius: BorderRadius.circular(20),
      child: Container(
        decoration: BoxDecoration(
          color: deepBlue,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: Colors.white.withValues(alpha: 0.07),
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(15),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Center(
                  child: Text(
                    country.flag,
                    style: const TextStyle(fontSize: 55),
                  ),
                ),
              ),
              Text(
                country.name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: GoogleFonts.poppins(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 3),
              Text(
                country.capital,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: GoogleFonts.poppins(
                  color: blueGray,
                  fontSize: 11,
                ),
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'Explore cities',
                      style: GoogleFonts.poppins(
                        color: sunsetOrange,
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  const Icon(
                    Icons.arrow_forward_rounded,
                    color: sunsetOrange,
                    size: 17,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildError() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(25),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.cloud_off_rounded,
              color: blueGray,
              size: 45,
            ),
            const SizedBox(height: 12),
            Text(
              _errorMessage!,
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(
                color: blueGray,
                fontSize: 13,
              ),
            ),
            const SizedBox(height: 15),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  _isLoading = true;
                  _errorMessage = null;
                });
                _loadCountries();
              },
              child: const Text('Coba Lagi'),
            ),
          ],
        ),
      ),
    );
  }
}
