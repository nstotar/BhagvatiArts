import 'package:flutter/material.dart';
import 'package:bhagvati_arts/core/services/auth_service.dart';
import 'package:bhagvati_arts/core/services/user_creation_service.dart';

class UserCreationScreen extends StatefulWidget {
  const UserCreationScreen({super.key});

  @override
  State<UserCreationScreen> createState() => _UserCreationScreenState();
}

class _UserCreationScreenState extends State<UserCreationScreen> {
  final _formKey = GlobalKey<FormState>();

  // Controllers
  final _fullNameController = TextEditingController();
  final _usernameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  List<dynamic> _availableBuyers = [];
  String? _selectedBuyerId;
  bool _allowWhatsApp = false;
  bool _isFetchingBuyers = true;

  @override
  void initState() {
    super.initState();
    _fetchBuyers();
    
    // Auto-fill phone number from AuthService
    final authService = AuthService();
    if (authService.phone != null) {
      // Clean up the +91 if present so it looks clean in the text field
      String cleanPhone = authService.phone!;
      if (cleanPhone.startsWith('+91')) {
        cleanPhone = cleanPhone.substring(3);
      } else if (cleanPhone.length == 12 && cleanPhone.startsWith('91')) {
        cleanPhone = cleanPhone.substring(2);
      }
      _phoneController.text = cleanPhone;
    }
  }

  bool _isLoading = false;
  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;

  Future<void> _fetchBuyers() async {
    try {
      final userCreationService = UserCreationService();
      final buyers = await userCreationService.getBuyers();
      setState(() {
        _availableBuyers = buyers;
        _isFetchingBuyers = false;
      });
    } catch (e) {
      setState(() => _isFetchingBuyers = false);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error fetching buyer types: $e')),
        );
      }
    }
  }

  @override
  void dispose() {
    _fullNameController.dispose();
    _usernameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  Future<void> _submitForm() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    try {
      final userCreationService = UserCreationService();
      await userCreationService.createUser(
        fullName: _fullNameController.text,
        email: _emailController.text,
        phoneNumber: _phoneController.text,
        buyerType: _selectedBuyerId!,
        allowWhatsApp: _allowWhatsApp,
        username: _usernameController.text,
        password: _passwordController.text,
      );

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Account created successfully!')),
        );
        Navigator.pop(context); // Go back to login
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: $e')),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  Widget _buildTextField(
    String label,
    TextEditingController controller, {
    bool isPassword = false,
    TextInputType keyboardType = TextInputType.text,
    IconData? prefixIcon,
    bool? obscureText,
    VoidCallback? toggleObscure,
    String? Function(String?)? validator,
    bool readOnly = false,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: TextFormField(
        controller: controller,
        readOnly: readOnly,
        obscureText: obscureText ?? false,
        keyboardType: keyboardType,
        validator: validator ??
            (val) => val == null || val.isEmpty ? 'Please enter $label' : null,
        decoration: InputDecoration(
          labelText: label,
          labelStyle: TextStyle(color: Colors.grey.shade600),
          filled: true,
          fillColor: Colors.white,
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          prefixIcon:
              prefixIcon != null ? Icon(prefixIcon, color: Colors.grey) : null,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Colors.grey.shade300),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Colors.grey.shade300),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Color(0xFFFF6A3D), width: 1.5),
          ),
          suffixIcon: isPassword && obscureText != null && toggleObscure != null
              ? IconButton(
                  icon: Icon(
                    obscureText
                        ? Icons.visibility_off_outlined
                        : Icons.visibility_outlined,
                    color: Colors.grey,
                  ),
                  onPressed: toggleObscure,
                )
              : null,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F3F0),
      appBar: AppBar(
        title: const Text('Create an Account',
            style:
                TextStyle(color: Colors.black87, fontWeight: FontWeight.bold)),
        backgroundColor: const Color(0xFFF5F3F0),
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black87),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: 12),

                // Account Details
                const Text('Account Details',
                    style:
                        TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                const SizedBox(height: 12),
                _buildTextField('Full Name', _fullNameController,
                    prefixIcon: Icons.person),
                _buildTextField('Username', _usernameController,
                    prefixIcon: Icons.person_outline),
                _buildTextField('Email Address', _emailController,
                    prefixIcon: Icons.email_outlined,
                    keyboardType: TextInputType.emailAddress),
                _buildTextField('Phone Number', _phoneController,
                    prefixIcon: Icons.phone_android_outlined,
                    keyboardType: TextInputType.phone,
                    readOnly: true),

                // Dropdown for Buyer_Type
                Padding(
                  padding: const EdgeInsets.only(bottom: 16.0),
                  child: DropdownButtonFormField<String>(
                    value: _selectedBuyerId,
                    items: _availableBuyers.map((buyer) {
                      return DropdownMenuItem<String>(
                        value: buyer['_id'].toString(),
                        child: Text(buyer['Buyer_Type'] ?? 'Unknown'),
                      );
                    }).toList(),
                    onChanged: (val) {
                      setState(() {
                        _selectedBuyerId = val;
                      });
                    },
                    validator: (val) => val == null || val.isEmpty
                        ? 'Please select a Buyer Type'
                        : null,
                    hint: _isFetchingBuyers
                        ? const Text('Loading buyer types...')
                        : const Text('Select Buyer Type'),
                    decoration: InputDecoration(
                      labelText: 'Buyer Type',
                      labelStyle: TextStyle(color: Colors.grey.shade600),
                      filled: true,
                      fillColor: Colors.white,
                      contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 14),
                      prefixIcon: const Icon(
                          Icons.store_mall_directory_outlined,
                          color: Colors.grey),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(color: Colors.grey.shade300),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(color: Colors.grey.shade300),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: const BorderSide(
                            color: Color(0xFFFF6A3D), width: 1.5),
                      ),
                    ),
                  ),
                ),

                // Checkbox for Allow_WhatsApp
                Padding(
                  padding: const EdgeInsets.only(bottom: 16.0),
                  child: CheckboxListTile(
                    value: _allowWhatsApp,
                    onChanged: (val) {
                      setState(() {
                        _allowWhatsApp = val ?? false;
                      });
                    },
                    title: const Text('Allow WhatsApp Notifications',
                        style: TextStyle(fontSize: 14)),
                    controlAffinity: ListTileControlAffinity.leading,
                    contentPadding: EdgeInsets.zero,
                    activeColor: const Color(0xFFFF6A3D),
                    checkColor: Colors.white,
                  ),
                ),

                _buildTextField('Password', _passwordController,
                    isPassword: true,
                    obscureText: _obscurePassword,
                    prefixIcon: Icons.lock_outline,
                    toggleObscure: () =>
                        setState(() => _obscurePassword = !_obscurePassword),
                    validator: (val) {
                      if (val == null || val.length < 6)
                        return 'Password must be at least 6 characters';
                      return null;
                    }),
                _buildTextField('Confirm Password', _confirmPasswordController,
                    isPassword: true,
                    obscureText: _obscureConfirmPassword,
                    prefixIcon: Icons.lock_outline,
                    toggleObscure: () => setState(() =>
                        _obscureConfirmPassword = !_obscureConfirmPassword),
                    validator: (val) {
                      if (val != _passwordController.text)
                        return 'Passwords do not match';
                      return null;
                    }),

                const SizedBox(height: 24),

                SizedBox(
                  height: 50,
                  child: ElevatedButton(
                    onPressed: _isLoading ? null : _submitForm,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFFF6A3D),
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(25),
                      ),
                      elevation: 2,
                    ),
                    child: _isLoading
                        ? const SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(
                                color: Colors.white, strokeWidth: 2))
                        : const Text('Create Account',
                            style: TextStyle(
                                fontSize: 16, fontWeight: FontWeight.bold)),
                  ),
                ),
                const SizedBox(height: 30),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
