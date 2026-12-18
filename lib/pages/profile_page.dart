
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';

import '../services/profile_service.dart';
import '../services/favorite_service.dart';
import '../services/wishlist_service.dart';

class ProfilePage extends StatefulWidget {
  final bool isDarkMode;
  final ValueChanged<bool> onThemeChanged;

  const ProfilePage({
    super.key,
    required this.isDarkMode,
    required this.onThemeChanged,
  });

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  static const Color navyBlue = Color(0xFF0B1730);
  static const Color deepBlue = Color(0xFF172B4D);
  static const Color sunsetOrange = Color(0xFFFF941F);
  static const Color blueGray = Color(0xFFAAB8CC);

  final ProfileService _profileService = ProfileService();
  final FavoriteService _favoriteService = FavoriteService();
  final WishlistService _wishlistService = WishlistService();

  String _name = 'Traveler';
  String _email = '';
  String _photoPath = '';

  int _favoriteCount = 0;
  int _wishlistCount = 0;

  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadProfile();
  }

  Future<void> _loadProfile() async {
    final name = await _profileService.getName();
    final email = await _profileService.getEmail();
    final photo = await _profileService.getPhoto();
    final favorites = await _favoriteService.getFavorites();
    final wishlist = await _wishlistService.getWishlist();

    if (!mounted) return;

    setState(() {
      _name = name;
      _email = email;
      _photoPath = photo;
      _favoriteCount = favorites.length;
      _wishlistCount = wishlist.length;
      _isLoading = false;
    });
  }

  Future<void> _pickPhoto() async {
    final picker = ImagePicker();

    final pickedFile = await picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 85,
    );

    if (pickedFile == null) return;

    final directory = await getApplicationDocumentsDirectory();

    final extension = pickedFile.path.split('.').last;
    final fileName =
        'profile_${DateTime.now().millisecondsSinceEpoch}.$extension';

    final savedFile = await File(pickedFile.path).copy(
      '${directory.path}/$fileName',
    );

    await _profileService.saveProfile(
      name: _name,
      email: _email,
      photoPath: savedFile.path,
    );

    if (!mounted) return;

    setState(() {
      _photoPath = savedFile.path;
    });
  }

  Future<void> _editProfile() async {
    final nameController = TextEditingController(text: _name);
    final emailController = TextEditingController(text: _email);

    final result = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: deepBlue,
          title: const Text(
            'Edit Profile',
            style: TextStyle(color: Colors.white),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameController,
                style: const TextStyle(color: Colors.white),
                decoration: _inputDecoration('Nama Pengguna'),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: emailController,
                keyboardType: TextInputType.emailAddress,
                style: const TextStyle(color: Colors.white),
                decoration: _inputDecoration('Email'),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: const Text(
                'Batal',
                style: TextStyle(color: blueGray),
              ),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: sunsetOrange,
                foregroundColor: navyBlue,
              ),
              onPressed: () => Navigator.pop(dialogContext, true),
              child: const Text('Simpan'),
            ),
          ],
        );
      },
    );

    if (result == true) {
      final newName = nameController.text.trim();
      final newEmail = emailController.text.trim();

      if (newName.isEmpty) {
        if (!mounted) return;

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Profil berhasil diperbarui'),
          ),
        );
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Nama tidak boleh kosong')),
        );
      } else {
        await _profileService.saveProfile(
          name: newName,
          email: newEmail,
          photoPath: _photoPath,
        );

        if (mounted) {
          setState(() {
            _name = newName;
            _email = newEmail;
          });
        }
      }
    }

    nameController.dispose();
    emailController.dispose();
  }


  InputDecoration _inputDecoration(String label) {
    return InputDecoration(
      labelText: label,
      labelStyle: const TextStyle(color: blueGray),
      filled: true,
      fillColor: Color(0xFF0B1730),
      contentPadding: const EdgeInsets.symmetric(
        horizontal: 14,
        vertical: 14,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: blueGray),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: sunsetOrange, width: 1.5),
      ),
    );
  }


  void _showAbout() {
    showAboutDialog(
      context: context,
      applicationName: 'World Explorer',
      applicationVersion: '1.0.0',
      applicationIcon: const Icon(
        Icons.public_rounded,
        color: sunsetOrange,
        size: 40,
      ),
      applicationLegalese: 'Discover the world, one place at a time.',
    );
  }


  Widget _buildMenuItem({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      child: Material(
        color: deepBlue,
        borderRadius: BorderRadius.circular(16),
        clipBehavior: Clip.antiAlias,
        child: ListTile(
          onTap: onTap,
          leading: Icon(icon, color: sunsetOrange),
          title: Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w600,
              fontSize: 14,
            ),
          ),
          trailing: const Icon(
            Icons.chevron_right_rounded,
            color: blueGray,
          ),
        ),
      ),
    );
  }


  Widget _buildStatCard({
    required IconData icon,
    required int count,
    required String label,
  }) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 18),
        decoration: BoxDecoration(
          color: deepBlue,
          borderRadius: BorderRadius.circular(18),
        ),
        child: Column(
          children: [
            Icon(icon, color: sunsetOrange, size: 25),
            const SizedBox(height: 10),
            Text(
              count.toString(),
              style: const TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: const TextStyle(
                color: blueGray,
                fontSize: 11,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final hasPhoto = _photoPath.isNotEmpty &&
        File(_photoPath).existsSync();

    return Scaffold(
      backgroundColor: navyBlue,
      body: SafeArea(
        child: _isLoading
            ? const Center(
          child: CircularProgressIndicator(
            color: sunsetOrange,
          ),
        )
            : RefreshIndicator(
          color: sunsetOrange,
          backgroundColor: deepBlue,
          onRefresh: _loadProfile,
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.fromLTRB(20, 18, 20, 30),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'My Profile',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 25,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    IconButton(
                      onPressed: _showAbout,
                      icon: const Icon(
                        Icons.info_outline_rounded,
                        color: blueGray,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 22),


                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(22),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [deepBlue, Color(0xFF203D65)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: Column(
                    children: [
                      Stack(
                        children: [
                          CircleAvatar(
                            radius: 48,
                            backgroundColor: navyBlue,
                            backgroundImage: hasPhoto ? FileImage(File(_photoPath)) : null,
                            child: hasPhoto
                                ? null
                                : const Icon(
                              Icons.person_rounded,
                              color: sunsetOrange,
                              size: 55,
                            ),
                          ),
                          Positioned(
                            bottom: 0,
                            right: 0,
                            child: GestureDetector(
                              onTap: _pickPhoto,
                              child: Container(
                                padding: const EdgeInsets.all(7),
                                decoration: const BoxDecoration(
                                  color: sunsetOrange,
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(
                                  Icons.camera_alt_rounded,
                                  color: navyBlue,
                                  size: 17,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 16),

                      Text(
                        _name,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 23,
                          fontWeight: FontWeight.w800,
                        ),
                      ),

                      const SizedBox(height: 5),

                      Text(
                        _email.isEmpty ? 'Travel Enthusiast' : _email,
                        style: const TextStyle(
                          color: blueGray,
                          fontSize: 13,
                        ),
                      ),
                      const SizedBox(height: 16),

                      OutlinedButton.icon(
                        onPressed: _editProfile,
                        icon: const Icon(Icons.edit_rounded, size: 16),
                        label: const Text('Edit Profile'),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: sunsetOrange,
                          side: const BorderSide(color: sunsetOrange),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),


                const SizedBox(height: 28),

                const Text(
                  'YOUR TRAVEL ACTIVITY',
                  style: TextStyle(
                    color: blueGray,
                    fontSize: 12,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 1.2,
                  ),
                ),

                const SizedBox(height: 14),

                Row(
                  children: [
                    _buildStatCard(
                      icon: Icons.favorite_rounded,
                      count: _favoriteCount,
                      label: 'Favorite Countries',
                    ),
                    const SizedBox(width: 14),
                    _buildStatCard(
                      icon: Icons.luggage_rounded,
                      count: _wishlistCount,
                      label: 'Travel Wishlist',
                    ),
                  ],
                ),

                const SizedBox(height: 30),

                const Text(
                  'ACCOUNT',
                  style: TextStyle(
                    color: blueGray,
                    fontSize: 12,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 1.2,
                  ),
                ),

                const SizedBox(height: 14),

                _buildMenuItem(
                  icon: Icons.info_outline_rounded,
                  title: 'About World Explorer',
                  onTap: _showAbout,
                ),

                const SizedBox(height: 18),

                const Center(
                  child: Text(
                    'WORLD EXPLORER • VERSION 1.0.0',
                    style: TextStyle(
                      color: blueGray,
                      fontSize: 10,
                      letterSpacing: 1,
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
}
