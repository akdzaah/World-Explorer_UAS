import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../services/wishlist_service.dart';

class TripCompletedPage extends StatefulWidget {
  final String cityName;
  final String countryCode;
  final String countryName;
  final String initialPhotoPath;
  final String initialCaption;
  final int initialRating;

  const TripCompletedPage({
    super.key,
    required this.cityName,
    required this.countryCode,
    required this.countryName,
    this.initialPhotoPath = '',
    this.initialCaption = '',
    this.initialRating = 0,
  });

  @override
  State<TripCompletedPage> createState() => _TripCompletedPageState();
}

class _TripCompletedPageState extends State<TripCompletedPage> {
  final WishlistService _wishlistService = WishlistService();
  final ImagePicker _picker = ImagePicker();

  final TextEditingController _captionController =
  TextEditingController();

  String _photoPath = '';
  int _rating = 0;
  bool _isSaving = false;

  @override
  void initState() {
    super.initState();

    _photoPath = widget.initialPhotoPath;
    _rating = widget.initialRating;
    _captionController.text = widget.initialCaption;
  }

  static const Color navy = Color(0xFF0B1730);
  static const Color deepBlue = Color(0xFF172B4D);
  static const Color orange = Color(0xFFFF941F);
  static const Color white = Color(0xFFFFFFFF);
  static const Color muted = Color(0xFFAAB8CC);

  @override
  void dispose() {
    _captionController.dispose();
    super.dispose();
  }

  Future<void> _pickPhoto() async {
    final XFile? image = await _picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 85,
    );

    if (image == null) {
      return;
    }

    setState(() {
      _photoPath = image.path;
    });
  }

  Future<void> _finishTrip() async {
    if (_rating == 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Kasih rating dulu untuk menyimpan memory ⭐',
          ),
        ),
      );
      return;
    }

    setState(() {
      _isSaving = true;
    });

    try {
      await _wishlistService.updateVisited(
        widget.cityName,
        widget.countryCode,
        true,
      );

      await _wishlistService.updateRating(
        widget.cityName,
        widget.countryCode,
        _rating,
      );

      await _wishlistService.updatePhoto(
        widget.cityName,
        widget.countryCode,
        _photoPath,
      );

      await _wishlistService.updateCaption(
        widget.cityName,
        widget.countryCode,
        _captionController.text.trim(),
      );

      if (!mounted) {
        return;
      }

      Navigator.pop(context, true);
    } catch (e) {
      if (!mounted) {
        return;
      }

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Gagal menyimpan memory: $e',
          ),
        ),
      );

      setState(() {
        _isSaving = false;
      });
    }
  }

  Widget _buildHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                color: orange.withValues(alpha: 0.14),
                shape: BoxShape.circle,
                border: Border.all(
                  color: orange.withValues(alpha: 0.35),
                ),
              ),
              child: const Icon(
                Icons.flight_takeoff_rounded,
                color: orange,
                size: 21,
              ),
            ),
            const SizedBox(width: 12),
            const Text(
              'TRIP COMPLETED',
              style: TextStyle(
                color: orange,
                fontSize: 11,
                fontWeight: FontWeight.w900,
                letterSpacing: 1.5,
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),
        Text(
          widget.cityName,
          style: const TextStyle(
            color: white,
            fontSize: 34,
            height: 1,
            fontWeight: FontWeight.w900,
            letterSpacing: -1,
          ),
        ),
        const SizedBox(height: 7),
        Row(
          children: [
            const Icon(
              Icons.location_on_rounded,
              color: orange,
              size: 15,
            ),
            const SizedBox(width: 5),
            Text(
              widget.countryName,
              style: const TextStyle(
                color: muted,
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
        const SizedBox(height: 15),
        const Text(
          '“Every trip leaves a story.”',
          style: TextStyle(
            color: Color(0xFFD9E2F0),
            fontSize: 14,
            fontStyle: FontStyle.italic,
            height: 1.4,
          ),
        ),
      ],
    );
  }

  Widget _buildPhotoSection() {
    final hasPhoto =
        _photoPath.isNotEmpty && File(_photoPath).existsSync();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionLabel(
          eyebrow: '01',
          title: 'YOUR MEMORY',
          subtitle: 'Capture one moment from the trip.',
        ),
        const SizedBox(height: 14),
        GestureDetector(
          onTap: _pickPhoto,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            width: double.infinity,
            height: 250,
            decoration: BoxDecoration(
              color: deepBlue,
              borderRadius: BorderRadius.circular(26),
              border: Border.all(
                color: hasPhoto
                    ? orange.withValues(alpha: 0.55)
                    : const Color(0xFF30496D),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.18),
                  blurRadius: 20,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: hasPhoto
                ? Stack(
              fit: StackFit.expand,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(25),
                  child: Image.file(
                    File(_photoPath),
                    fit: BoxFit.cover,
                  ),
                ),
                Positioned(
                  left: 15,
                  top: 15,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 11,
                      vertical: 7,
                    ),
                    decoration: BoxDecoration(
                      color: navy.withValues(alpha: 0.82),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.photo_camera_rounded,
                          color: orange,
                          size: 14,
                        ),
                        SizedBox(width: 5),
                        Text(
                          'MY MEMORY',
                          style: TextStyle(
                            color: white,
                            fontSize: 9,
                            fontWeight: FontWeight.w900,
                            letterSpacing: 1,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Positioned(
                  right: 15,
                  bottom: 15,
                  child: Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: navy.withValues(alpha: 0.82),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.edit_rounded,
                      color: white,
                      size: 17,
                    ),
                  ),
                ),
              ],
            )
                : Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 64,
                  height: 64,
                  decoration: BoxDecoration(
                    color: orange.withValues(alpha: 0.13),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.add_a_photo_rounded,
                    color: orange,
                    size: 28,
                  ),
                ),
                const SizedBox(height: 15),
                const Text(
                  'Add your memory',
                  style: TextStyle(
                    color: white,
                    fontSize: 17,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  'Tap to choose a photo from your gallery',
                  style: TextStyle(
                    color: muted,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 11),
        Row(
          children: [
            const Icon(
              Icons.auto_awesome_rounded,
              color: orange,
              size: 14,
            ),
            const SizedBox(width: 6),
            Text(
              hasPhoto
                  ? 'Tap the photo to change it'
                  : 'Make this trip a memory',
              style: const TextStyle(
                color: muted,
                fontSize: 11,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildCaptionSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionLabel(
          eyebrow: '02',
          title: 'WRITE YOUR STORY',
          subtitle: 'A few words are enough.',
        ),

        const SizedBox(height: 14),

        Container(
          width: double.infinity,
          height: 160,
          decoration: BoxDecoration(
            color: const Color(0xFF172B4D),
            borderRadius: BorderRadius.circular(24),
            border: Border.all(
              color: const Color(0xFF30496D),
            ),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(24),
            child: Material(
              color: const Color(0xFF172B4D),
              child: TextField(
                controller: _captionController,
                maxLines: null,
                expands: true,

                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  height: 1.5,
                ),

                cursorColor: const Color(0xFFFF941F),

                decoration: const InputDecoration(
                  filled: true,
                  fillColor: Color(0xFF172B4D),

                  hintText: 'What made this trip special?',
                  hintStyle: TextStyle(
                    color: Color(0xFF71829C),
                    fontSize: 13,
                    fontStyle: FontStyle.italic,
                  ),

                  border: InputBorder.none,
                  enabledBorder: InputBorder.none,
                  focusedBorder: InputBorder.none,

                  contentPadding: EdgeInsets.fromLTRB(
                    20,
                    18,
                    20,
                    18,
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildRatingSection() {
    String ratingText;

    switch (_rating) {
      case 1:
        ratingText = 'Not my best trip 😶';
        break;
      case 2:
        ratingText = 'It was okay 🙂';
        break;
      case 3:
        ratingText = 'Pretty good ✨';
        break;
      case 4:
        ratingText = 'Loved the trip! 🧡';
        break;
      case 5:
        ratingText = 'Absolutely unforgettable! ✨';
        break;
      default:
        ratingText = 'How was your trip?';
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionLabel(
          eyebrow: '03',
          title: 'RATE THE VIBE',
          subtitle: 'How would you remember this trip?',
        ),
        const SizedBox(height: 16),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.fromLTRB(
            20,
            20,
            20,
            18,
          ),
          decoration: BoxDecoration(
            color: deepBlue,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(
              color: _rating > 0
                  ? orange.withValues(alpha: 0.45)
                  : const Color(0xFF30496D),
            ),
          ),
          child: Column(
            children: [
              Row(
                mainAxisAlignment:
                MainAxisAlignment.center,
                children: List.generate(
                  5,
                      (index) {
                    final starNumber = index + 1;
                    final selected =
                        starNumber <= _rating;

                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          _rating = starNumber;
                        });
                      },
                      child: AnimatedContainer(
                        duration:
                        const Duration(milliseconds: 180),
                        margin: const EdgeInsets.symmetric(
                          horizontal: 4,
                        ),
                        child: Icon(
                          selected
                              ? Icons.star_rounded
                              : Icons.star_outline_rounded,
                          color: selected
                              ? orange
                              : const Color(0xFF5E6E86),
                          size: selected ? 39 : 36,
                        ),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 11),
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 200),
                child: Text(
                  ratingText,
                  key: ValueKey(ratingText),
                  style: TextStyle(
                    color: _rating > 0
                        ? orange
                        : muted,
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSectionLabel({
    required String eyebrow,
    required String title,
    required String subtitle,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 28,
          height: 28,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: orange.withValues(alpha: 0.13),
            borderRadius: BorderRadius.circular(9),
          ),
          child: Text(
            eyebrow,
            style: const TextStyle(
              color: orange,
              fontSize: 10,
              fontWeight: FontWeight.w900,
            ),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment:
            CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  color: white,
                  fontSize: 13,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 1.1,
                ),
              ),
              const SizedBox(height: 3),
              Text(
                subtitle,
                style: const TextStyle(
                  color: muted,
                  fontSize: 11,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildFinishButton() {
    return Column(
      children: [
        SizedBox(
          width: double.infinity,
          height: 58,
          child: ElevatedButton(
            onPressed: _isSaving
                ? null
                : _finishTrip,
            style: ElevatedButton.styleFrom(
              backgroundColor: orange,
              foregroundColor: white,
              disabledBackgroundColor:
              const Color(0xFF52647D),
              disabledForegroundColor:
              const Color(0xFFB8C1CF),
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18),
              ),
            ),
            child: _isSaving
                ? const SizedBox(
              width: 21,
              height: 21,
              child: CircularProgressIndicator(
                strokeWidth: 2.2,
                color: white,
              ),
            )
                : const Row(
              mainAxisAlignment:
              MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.auto_awesome_rounded,
                  size: 19,
                ),
                SizedBox(width: 9),
                Text(
                  'SAVE MY MEMORY',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 1,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 10),
        const Text(
          'Your memory will be saved to Wishlist Traveling.',
          textAlign: TextAlign.center,
          style: TextStyle(
            color: Color(0xFF71829C),
            fontSize: 10,
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: navy,
      appBar: AppBar(
        backgroundColor: navy,
        foregroundColor: white,
        elevation: 0,
        title: const Text(
          'Travel Memory',
          style: TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.w800,
          ),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.fromLTRB(
            20,
            10,
            20,
            35,
          ),
          child: Column(
            crossAxisAlignment:
            CrossAxisAlignment.start,
            children: [
              _buildHeader(),

              const SizedBox(height: 32),

              _buildPhotoSection(),

              const SizedBox(height: 30),

              _buildCaptionSection(),

              const SizedBox(height: 30),

              _buildRatingSection(),

              const SizedBox(height: 32),

              _buildFinishButton(),
            ],
          ),
        ),
      ),
    );
  }
}