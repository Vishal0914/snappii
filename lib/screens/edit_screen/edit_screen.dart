import 'package:flutter/material.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final _nameController = TextEditingController(text: 'Richa');
  final _bioController = TextEditingController(text: "I'm a Content Creator");
  final _categoryController = TextEditingController(text: 'Beauty');
  final _genderController = TextEditingController(text: 'Female');
  final _stateController = TextEditingController(text: 'Delhi');
  final _cityController = TextEditingController(text: 'New delhi');
  final _dobController = TextEditingController(text: '23-04-2006');
  final _phoneController = TextEditingController(text: '9997776665');
  final _addressController = TextEditingController(text: 'richaa09@gmail.com');

  @override
  void dispose() {
    _nameController.dispose();
    _bioController.dispose();
    _categoryController.dispose();
    _genderController.dispose();
    _stateController.dispose();
    _cityController.dispose();
    _dobController.dispose();
    _phoneController.dispose();
    _addressController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffFFFFFF),
      appBar: AppBar(
        backgroundColor: const Color(0xffFFFFFF),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.chevron_left, color: Color(0xFFBB93FF), size: 28),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Edit Profile',
          style: TextStyle(
            color: Color(0xFF9B59B6),
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        titleSpacing: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          children: [
            const SizedBox(height: 12),

            // Profile Avatar
            Center(
              child: Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: const Color(0xFFBB93FF), width: 2),
                  image: const DecorationImage(
                    image: NetworkImage(
                      'https://images.unsplash.com/photo-1487412720507-e7ab37603c6f?w=200',
                    ),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 10),

            // Name
            _buildLabel('Name'),
            _buildTextField(_nameController),
            const SizedBox(height: 10),

            // Bio
            _buildLabel('Bio'),
            _buildTextField(_bioController),
            const SizedBox(height: 10),

            // Category
            _buildLabel('Category'),
            _buildTextField(_categoryController),
            const SizedBox(height: 10),

            // Gender
            _buildLabel('Gender'),
            _buildTextField(_genderController),
            const SizedBox(height: 10),

            // State & City row
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildLabel('State'),
                      _buildTextField(_stateController),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildLabel('City'),
                      _buildTextField(_cityController),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),

            // Date of Birth
            _buildLabel('Date of Birth'),
            _buildTextField(_dobController, suffixIcon: Icons.calendar_today_outlined),
            const SizedBox(height: 10),

            // Phone Number
            _buildLabel('Phone Number'),
            _buildTextField(_phoneController, keyboardType: TextInputType.phone),
            const SizedBox(height: 10),

            // Address Details
            _buildLabel('Address Details'),
            _buildTextField(_addressController, keyboardType: TextInputType.emailAddress),
            const SizedBox(height: 50),

            // Save Button
            SizedBox(
              width: double.infinity,
              height: 52,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFFBB93FF), Color(0xFF78078FF)],
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                  ),
                  borderRadius: BorderRadius.circular(30),
                ),
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.transparent,
                    shadowColor: Colors.transparent,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: const Text(
                    'Save',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Text(
          text,
          style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w500,
            color: Color(0xff4D4D4D),
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(
      TextEditingController controller, {
        TextInputType keyboardType = TextInputType.text,
        IconData? suffixIcon,
      }) {
    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      style: const TextStyle(fontSize: 14, color: Color(0xff4D4D4D)),
      decoration: InputDecoration(
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        filled: true,
        fillColor: Colors.white,
        suffixIcon: suffixIcon != null
            ? Icon(suffixIcon, color: Colors.black45, size: 18)
            : null,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: Color(0xFFE0E0E0)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: Color(0xFFE0E0E0)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: Color(0xFF9B59B6), width: 1.5),
        ),
      ),
    );
  }
}