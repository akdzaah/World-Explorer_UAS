
import 'package:flutter/material.dart';

import '../models/city.dart';

class CityDetailPage extends StatelessWidget {
  final City city;
  final String countryName;

  const CityDetailPage({
    super.key,
    required this.city,
    required this.countryName,
  });

  static const darkNavy = Color(0xFF0B1730);
  static const deepBlue = Color(0xFF172B4D);
  static const sunsetOrange = Color(0xFFFF941F);
  static const white = Color(0xFFFFFFFF);
  static const blueGray = Color(0xFFAAB8CC);

  String _formatPopulation(int population) {
    if (population >= 1000000) {
      return '${(population / 1000000).toStringAsFixed(1)} juta';
    }

    if (population >= 1000) {
      return '${(population / 1000).toStringAsFixed(1)} ribu';
    }

    return population.toString();
  }

  String _formatCoordinate(double value, bool isLatitude) {
    final direction = isLatitude
        ? (value >= 0 ? 'N' : 'S')
        : (value >= 0 ? 'E' : 'W');

    return '${value.abs().toStringAsFixed(2)}° $direction';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: darkNavy,
      appBar: AppBar(
        backgroundColor: darkNavy,
        foregroundColor: white,
        elevation: 0,
        title: const Text(
          'City Details',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 10, 20, 32),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [
                    deepBlue,
                    Color(0xFF203A67),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(28),
                border: Border.all(
                  color: white.withValues(alpha: 0.08),
                ),
              ),
              child: Stack(
                children: [
                  Positioned(
                    right: -15,
                    top: -20,
                    child: Container(
                      width: 120,
                      height: 120,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: sunsetOrange.withValues(alpha: 0.08),
                      ),
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 64,
                        height: 64,
                        decoration: BoxDecoration(
                          color: sunsetOrange.withValues(alpha: 0.14),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Icon(
                          Icons.location_city_rounded,
                          color: sunsetOrange,
                          size: 32,
                        ),
                      ),
                      const SizedBox(height: 22),
                      const Text(
                        'CITY DESTINATION',
                        style: TextStyle(
                          color: sunsetOrange,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1.5,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        city.name,
                        style: const TextStyle(
                          color: white,
                          fontSize: 30,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          const Icon(
                            Icons.public_rounded,
                            color: blueGray,
                            size: 17,
                          ),
                          const SizedBox(width: 7),
                          Expanded(
                            child: Text(
                              '$countryName • ${city.countryCode}',
                              style: const TextStyle(
                                color: blueGray,
                                fontSize: 14,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            const Text(
              'City Information',
              style: TextStyle(
                color: white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            Row(
              children: [
                Expanded(
                  child: _InfoCard(
                    icon: Icons.people_alt_rounded,
                    title: 'Population',
                    value: _formatPopulation(city.population),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _InfoCard(
                    icon: Icons.schedule_rounded,
                    title: 'Timezone',
                    value: city.timezone,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: deepBlue,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: white.withValues(alpha: 0.06),
                ),
              ),
              child: Row(
                children: [
                  Container(
                    width: 46,
                    height: 46,
                    decoration: BoxDecoration(
                      color: sunsetOrange.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: const Icon(
                      Icons.location_on_rounded,
                      color: sunsetOrange,
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Coordinates',
                          style: TextStyle(
                            color: blueGray,
                            fontSize: 12,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '${_formatCoordinate(city.latitude, true)}  •  '
                              '${_formatCoordinate(city.longitude, false)}',
                          style: const TextStyle(
                            color: white,
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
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

class _InfoCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;

  const _InfoCard({
    required this.icon,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    const deepBlue = Color(0xFF172B4D);
    const sunsetOrange = Color(0xFFFF941F);
    const white = Color(0xFFFFFFFF);
    const blueGray = Color(0xFFAAB8CC);

    return Container(
      height: 125,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: deepBlue,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: white.withValues(alpha: 0.06),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            icon,
            color: sunsetOrange,
            size: 22,
          ),
          const Spacer(),
          Text(
            title,
            style: const TextStyle(
              color: blueGray,
              fontSize: 11,
            ),
          ),
          const SizedBox(height: 3),
          Text(
            value,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: white,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
