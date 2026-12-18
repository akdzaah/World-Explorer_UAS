import 'package:flutter/material.dart';

import '../services/wishlist_service.dart';
import '../services/notification_service.dart';

class AddDestinationPage extends StatefulWidget {
  final String? initialCity;
  final String? initialCountry;

  const AddDestinationPage({
    super.key,
    this.initialCity,
    this.initialCountry,
  });

  @override
  State<AddDestinationPage> createState() => _AddDestinationPageState();
}

class _AddDestinationPageState extends State<AddDestinationPage> {
  final _formKey = GlobalKey<FormState>();

  final _cityController = TextEditingController();
  final _countryController = TextEditingController();
  final _budgetController = TextEditingController();

  final WishlistService _wishlistService = WishlistService();

  DateTime? _selectedDate;
  bool _isSaving = false;

  static const Color navy = Color(0xFF0B1730);
  static const Color deepBlue = Color(0xFF172B4D);
  static const Color orange = Color(0xFFFF941F);
  static const Color white = Color(0xFFFFFFFF);
  static const Color muted = Color(0xFFAAB8CC);

  @override
  void initState() {
    super.initState();

    if (widget.initialCity != null) {
      _cityController.text = widget.initialCity!;
    }

    if (widget.initialCountry != null) {
      _countryController.text = widget.initialCountry!;
    }
  }

  @override
  void dispose() {
    _cityController.dispose();
    _countryController.dispose();
    _budgetController.dispose();
    super.dispose();
  }

  Future<void> _selectDate() async {
    final now = DateTime.now();

    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate ?? now,
      firstDate: now,
      lastDate: DateTime(now.year + 5),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.dark(
              primary: orange,
              surface: deepBlue,
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  String _formatDate(DateTime date) {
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

    return '${date.day} ${months[date.month - 1]} ${date.year}';
  }

  int _parseBudget() {
    final cleaned = _budgetController.text
        .replaceAll('.', '')
        .replaceAll(',', '')
        .replaceAll('Rp', '')
        .replaceAll(' ', '');

    return int.tryParse(cleaned) ?? 0;
  }


  Future<void> _saveDestination() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    if (_selectedDate == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Pilih tanggal perjalanan terlebih dahulu.'),
        ),
      );
      return;
    }

    final budget = _parseBudget();

    if (budget <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Masukkan budget perjalanan yang valid.'),
        ),
      );
      return;
    }

    setState(() {
      _isSaving = true;
    });

    try {
      final cityName = _cityController.text.trim();

      await _wishlistService.addCustomDestination(
        cityName: cityName,
        countryName: _countryController.text.trim(),
        budget: budget,
        travelDate: _selectedDate!.toIso8601String(),
      );

      if (!mounted) return;

      // Jadwalkan notifikasi tanpa menunggu prosesnya selesai.
      NotificationService.scheduleWishlistReminders(
        cityName: cityName,
        travelDate: _selectedDate!.toIso8601String(),
      ).catchError((error) {
        debugPrint('Gagal menjadwalkan notifikasi: $error');
      });

      setState(() {
        _isSaving = false;
      });

      Navigator.pop(context, true);
    } catch (error) {
      if (!mounted) return;

      setState(() {
        _isSaving = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Gagal menyimpan destinasi: $error'),
        ),
      );
    }
  }


  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required IconData icon,
    TextInputType? keyboardType,
    String? Function(String?)? validator,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: muted,
            fontSize: 11,
            fontWeight: FontWeight.w700,
            letterSpacing: 1.2,
          ),
        ),
        const SizedBox(height: 9),
        TextFormField(
          controller: controller,
          keyboardType: keyboardType,
          validator: validator,
          style: const TextStyle(
            color: white,
            fontSize: 15,
            fontWeight: FontWeight.w600,
          ),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: const TextStyle(
              color: muted,
              fontSize: 14,
            ),
            prefixIcon: Icon(
              icon,
              color: orange,
              size: 20,
            ),
            filled: true,
            fillColor: deepBlue,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 18,
              vertical: 16,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(18),
              borderSide: BorderSide.none,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(18),
              borderSide: BorderSide.none,
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(18),
              borderSide: const BorderSide(
                color: orange,
                width: 1.2,
              ),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(18),
              borderSide: const BorderSide(
                color: Colors.redAccent,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDateField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'TRAVEL DATE',
          style: TextStyle(
            color: muted,
            fontSize: 11,
            fontWeight: FontWeight.w700,
            letterSpacing: 1.2,
          ),
        ),
        const SizedBox(height: 9),
        InkWell(
          onTap: _selectDate,
          borderRadius: BorderRadius.circular(18),
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(
              horizontal: 18,
              vertical: 17,
            ),
            decoration: BoxDecoration(
              color: deepBlue,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(
                color: _selectedDate != null
                    ? orange.withValues(alpha: 0.7)
                    : Colors.transparent,
              ),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.calendar_month_rounded,
                  color: orange,
                  size: 21,
                ),
                const SizedBox(width: 13),
                Expanded(
                  child: Text(
                    _selectedDate == null
                        ? 'Pilih tanggal perjalanan'
                        : _formatDate(_selectedDate!),
                    style: TextStyle(
                      color: _selectedDate == null ? muted : white,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                const Icon(
                  Icons.arrow_forward_ios_rounded,
                  color: muted,
                  size: 14,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              padding: const EdgeInsets.all(11),
              decoration: BoxDecoration(
                color: orange.withValues(alpha: 0.12),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.flight_takeoff_rounded,
                color: orange,
                size: 22,
              ),
            ),
            const SizedBox(width: 12),
            const Text(
              'PLAN YOUR TRIP',
              style: TextStyle(
                color: orange,
                fontSize: 11,
                fontWeight: FontWeight.w800,
                letterSpacing: 2,
              ),
            ),
          ],
        ),
        const SizedBox(height: 18),
        Text(
          widget.initialCity != null
              ? 'Plan your trip\nto ${widget.initialCity}'
              : 'Where are you\nheading next?',
          style: const TextStyle(
            color: white,
            fontSize: 30,
            height: 1.05,
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 10),
        const Text(
          'Simpan destinasi impianmu dan mulai\nmerencanakan perjalanan berikutnya.',
          style: TextStyle(
            color: muted,
            fontSize: 13,
            height: 1.5,
          ),
        ),
      ],
    );
  }

  Widget _buildSaveButton() {
    return SizedBox(
      width: double.infinity,
      height: 56,
      child: ElevatedButton(
        onPressed: _isSaving ? null : _saveDestination,
        style: ElevatedButton.styleFrom(
          backgroundColor: orange,
          foregroundColor: navy,
          disabledBackgroundColor: orange.withValues(alpha: 0.5),
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
        ),
        child: _isSaving
            ? const SizedBox(
          width: 22,
          height: 22,
          child: CircularProgressIndicator(
            strokeWidth: 2.5,
            color: navy,
          ),
        )
            : const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.bookmark_add_rounded,
              size: 21,
            ),
            SizedBox(width: 9),
            Text(
              'SAVE DESTINATION',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w900,
                letterSpacing: 1.2,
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
      backgroundColor: navy,
      appBar: AppBar(
        backgroundColor: navy,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios_new_rounded,
            color: white,
            size: 19,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Add Destination',
          style: TextStyle(
            color: white,
            fontSize: 17,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 30),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHeader(),

                const SizedBox(height: 30),

                _buildTextField(
                  controller: _cityController,
                  label: 'DESTINATION',
                  hint: 'Contoh: Surabaya',
                  icon: Icons.location_city_rounded,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Nama kota wajib diisi.';
                    }

                    return null;
                  },
                ),

                const SizedBox(height: 20),

                _buildTextField(
                  controller: _countryController,
                  label: 'COUNTRY',
                  hint: 'Contoh: Indonesia',
                  icon: Icons.public_rounded,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Nama negara wajib diisi.';
                    }

                    return null;
                  },
                ),

                const SizedBox(height: 20),

                _buildTextField(
                  controller: _budgetController,
                  label: 'TRAVEL BUDGET',
                  hint: 'Contoh: 2000000',
                  icon: Icons.account_balance_wallet_rounded,
                  keyboardType: TextInputType.number,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Budget wajib diisi.';
                    }

                    return null;
                  },
                ),

                const SizedBox(height: 20),

                _buildDateField(),

                const SizedBox(height: 32),

                _buildSaveButton(),

                const SizedBox(height: 18),

                const Center(
                  child: Text(
                    'Your next adventure starts here ✈️',
                    style: TextStyle(
                      color: muted,
                      fontSize: 12,
                      fontStyle: FontStyle.italic,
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