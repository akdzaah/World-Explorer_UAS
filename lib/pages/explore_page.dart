
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'country_list_page.dart';
import 'world_map_page.dart';
import 'city_country_selection_page.dart';

class ExplorePage extends StatelessWidget {
  const ExplorePage({super.key});

  static const Color navyBlue = Color(0xFF0B1730);
  static const Color deepBlue = Color(0xFF172B4D);
  static const Color sunsetOrange = Color(0xFFFF941F);
  static const Color white = Color(0xFFFFFFFF);
  static const Color blueGray = Color(0xFFAAB8CC);

  void _openCountryList(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const CountryListPage(),
      ),
    );
  }

  void _openCityCountrySelection(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const CityCountrySelectionPage(),
      ),
    );
  }

  void _openWorldMap(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const WorldMapPage(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: navyBlue,
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.fromLTRB(20, 22, 20, 30),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'DISCOVER MORE',
                style: GoogleFonts.poppins(
                  color: sunsetOrange,
                  fontSize: 10,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 2,
                ),
              ),
              const SizedBox(height: 5),
              Text(
                'Eksplorasi Dunia 🌍',
                style: GoogleFonts.poppins(
                  color: white,
                  fontSize: 25,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 7),
              Text(
                'Temukan tempat baru dan mulai petualanganmu.',
                style: GoogleFonts.poppins(
                  color: blueGray,
                  fontSize: 12,
                  height: 1.6,
                ),
              ),

              const SizedBox(height: 25),

              // Hero section
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(22),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(26),
                  gradient: const LinearGradient(
                    colors: [
                      Color(0xFF29466F),
                      Color(0xFF172B4D),
                      Color(0xFF13213B),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: Stack(
                  children: [
                    Positioned(
                      right: -12,
                      bottom: -20,
                      child: Icon(
                        Icons.public_rounded,
                        size: 125,
                        color: white.withValues(alpha: 0.07),
                      ),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 11,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: sunsetOrange.withValues(alpha: 0.16),
                            borderRadius: BorderRadius.circular(30),
                          ),
                          child: Text(
                            'YOUR NEXT ADVENTURE',
                            style: GoogleFonts.poppins(
                              color: sunsetOrange,
                              fontSize: 9,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 1,
                            ),
                          ),
                        ),
                        const SizedBox(height: 17),
                        Text(
                          'The world is\nwaiting for you.',
                          style: GoogleFonts.poppins(
                            color: white,
                            fontSize: 23,
                            fontWeight: FontWeight.w900,
                            height: 1.25,
                          ),
                        ),
                        const SizedBox(height: 9),
                        Text(
                          'Jelajahi negara, kota, dan berbagai destinasi menarik.',
                          style: GoogleFonts.poppins(
                            color: blueGray,
                            fontSize: 11,
                            height: 1.6,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 28),

              Text(
                'PILIH PETUALANGANMU',
                style: GoogleFonts.poppins(
                  color: sunsetOrange,
                  fontSize: 10,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 1.5,
                ),
              ),
              const SizedBox(height: 5),
              Text(
                'Mulai Eksplorasi',
                style: GoogleFonts.poppins(
                  color: white,
                  fontSize: 19,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 15),

              _ExploreCard(
                icon: Icons.flag_rounded,
                title: 'Jelajahi Negara',
                description:
                'Temukan informasi negara dari berbagai belahan dunia.',
                tag: 'COUNTRY DISCOVERY',
                onTap: () => _openCountryList(context),
              ),

              const SizedBox(height: 13),

              _ExploreCard(
                icon: Icons.location_city_rounded,
                title: 'Jelajahi Kota',
                description:
                'Temukan berbagai kota dan lihat informasi detailnya.',
                tag: 'CITY EXPLORER',
                onTap: () => _openCityCountrySelection(context),
              ),

              const SizedBox(height: 13),

              _ExploreCard(
                icon: Icons.map_rounded,
                title: 'Peta Dunia',
                description:
                'Lihat peta dunia dan temukan lokasi menarik.',
                tag: 'WORLD MAP',
                onTap: () => _openWorldMap(context),
              ),

              const SizedBox(height: 25),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: deepBlue,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: white.withValues(alpha: 0.06),
                  ),
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.lightbulb_outline_rounded,
                      color: sunsetOrange,
                      size: 25,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        'Setiap perjalanan dimulai dari rasa ingin tahu. Yuk, temukan destinasi berikutnya!',
                        style: GoogleFonts.poppins(
                          color: blueGray,
                          fontSize: 10.5,
                          height: 1.6,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ExploreCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;
  final String tag;
  final VoidCallback onTap;

  const _ExploreCard({
    required this.icon,
    required this.title,
    required this.description,
    required this.tag,
    required this.onTap,
  });

  static const Color deepBlue = Color(0xFF172B4D);
  static const Color sunsetOrange = Color(0xFFFF941F);
  static const Color white = Color(0xFFFFFFFF);
  static const Color blueGray = Color(0xFFAAB8CC);

  @override
  Widget build(BuildContext context) {
    return Material(
      color: deepBlue,
      borderRadius: BorderRadius.circular(21),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(21),
        child: Container(
          padding: const EdgeInsets.all(17),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(21),
            border: Border.all(
              color: white.withValues(alpha: 0.06),
            ),
          ),
          child: Row(
            children: [
              Container(
                width: 55,
                height: 55,
                decoration: BoxDecoration(
                  color: sunsetOrange.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(17),
                ),
                child: Icon(
                  icon,
                  color: sunsetOrange,
                  size: 27,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      tag,
                      style: GoogleFonts.poppins(
                        color: sunsetOrange,
                        fontSize: 8,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 1,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      title,
                      style: GoogleFonts.poppins(
                        color: white,
                        fontSize: 14,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      description,
                      style: GoogleFonts.poppins(
                        color: blueGray,
                        fontSize: 10,
                        height: 1.5,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              const Icon(
                Icons.arrow_forward_ios_rounded,
                color: sunsetOrange,
                size: 16,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
