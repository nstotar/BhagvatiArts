// import 'package:flutter/material.dart';
// import 'package:bhagvati_arts/features/products/home_screen.dart';

// class LoginScreen extends StatefulWidget {
//   @override
//   _LoginScreenState createState() => _LoginScreenState();
// }

// class _LoginScreenState extends State<LoginScreen> {

//   final TextEditingController phoneController = TextEditingController();

//   final List<TextEditingController> otpControllers =
//       List.generate(4, (index) => TextEditingController());

//   bool showOtp = false;

//   void continueToOtp() {
//     if (phoneController.text.isEmpty) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text("Enter phone number")),
//       );
//     } else {
//       setState(() {
//         showOtp = true;
//       });
//     }
//   }

//   void verifyOtp() {
//     Navigator.pushReplacement(
//       context,
//       MaterialPageRoute(builder: (context) => HomeScreen()),
//     );
//   }

//   Widget otpBox(controller) {
//     return SizedBox(
//       width: 50,
//       child: TextField(
//         controller: controller,
//         textAlign: TextAlign.center,
//         keyboardType: TextInputType.number,
//         maxLength: 1,
//         decoration: InputDecoration(
//           counterText: "",
//           filled: true,
//           fillColor: Colors.white,
//           border: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(10),
//           ),
//         ),
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Color(0xFFF5F3F0),
//       body: SafeArea(
//         child: Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 25),
//           child: SingleChildScrollView(
//             child: Column(
//               children: [

//                 SizedBox(height: 20),

//                 // 🔶 LOGO
//                 Image.asset(
//                   'assets/images/logo.jpeg',
//                   height: 70,
//                 ),

//                 SizedBox(height: 20),

//                 Text(
//                   "Welcome to BhagvatiARTS",
//                   style: TextStyle(
//                     fontSize: 20,
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),

//                 SizedBox(height: 5),

//                 Text(
//                   "Your one-stop destination for wholesale decor and premium items",
//                   textAlign: TextAlign.center,
//                   style: TextStyle(color: Colors.grey),
//                 ),

//                 SizedBox(height: 25),

//                 // 🔶 MOBILE / EMAIL SWITCH (UI only)
//                 Container(
//                   padding: EdgeInsets.all(4),
//                   decoration: BoxDecoration(
//                     color: Colors.grey[200],
//                     borderRadius: BorderRadius.circular(25),
//                   ),
//                   child: Row(
//                     children: [
//                       Expanded(
//                         child: Container(
//                           padding: EdgeInsets.symmetric(vertical: 8),
//                           decoration: BoxDecoration(
//                             color: Colors.white,
//                             borderRadius: BorderRadius.circular(25),
//                           ),
//                           child: Center(child: Text("📞 Mobile")),
//                         ),
//                       ),
//                       Expanded(
//                         child: Center(child: Text("✉️ Email")),
//                       ),
//                     ],
//                   ),
//                 ),

//                 SizedBox(height: 20),

//                 // 🔶 PHONE FIELD
//                 Align(
//                   alignment: Alignment.centerLeft,
//                   child: Text("Mobile Number"),
//                 ),

//                 SizedBox(height: 8),

//                 TextField(
//                   controller: phoneController,
//                   keyboardType: TextInputType.phone,
//                   decoration: InputDecoration(
//                     hintText: "+91 98765 43210",
//                     filled: true,
//                     fillColor: Colors.white,
//                     prefixIcon: Icon(Icons.phone),
//                     border: OutlineInputBorder(
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                   ),
//                 ),

//                 SizedBox(height: 20),

//                 // 🔶 OTP BOXES
//                 if (showOtp)
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                     children: otpControllers.map((c) => otpBox(c)).toList(),
//                   ),

//                 SizedBox(height: 25),

//                 // 🔶 BUTTON
//                 SizedBox(
//                   width: double.infinity,
//                   height: 50,
//                   child: ElevatedButton(
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: Color(0xFFFF6A3D),
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(25),
//                       ),
//                     ),
//                     onPressed: showOtp ? verifyOtp : continueToOtp,
//                     child: Text(
//                       showOtp ? "Verify OTP" : "Continue to OTP",
//                       style: TextStyle(fontSize: 16),
//                     ),
//                   ),
//                 ),

//                 SizedBox(height: 20),

//                 Text("OR CONNECT WITH", style: TextStyle(color: Colors.grey)),

//                 SizedBox(height: 15),

//                 Row(
//                   children: [
//                     Expanded(
//                       child: OutlinedButton(
//                         onPressed: () {},
//                         child: Text("Google"),
//                       ),
//                     ),
//                     SizedBox(width: 10),
//                     Expanded(
//                       child: OutlinedButton(
//                         onPressed: () {},
//                         child: Text("Apple"),
//                       ),
//                     ),
//                   ],
//                 ),

//                 SizedBox(height: 20),

//                 Text(
//                   "New to BhagvatARTS? Join now",
//                   style: TextStyle(color: Colors.grey),
//                 ),

//                 SizedBox(height: 10),

//                 Text(
//                   "By continuing, you agree to our Terms of Service and Privacy Policy.",
//                   textAlign: TextAlign.center,
//                   style: TextStyle(fontSize: 10, color: Colors.grey),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

// import 'package:bhagvati_arts/core/services/auth_service.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:bhagvati_arts/core/routing/app_router.dart';

// class LoginScreen extends StatefulWidget {
//   const LoginScreen({super.key});

//   @override
//   State<LoginScreen> createState() => _LoginScreenState();
// }

// class _LoginScreenState extends State<LoginScreen> {
//   // ── Tab state ──────────────────────────────────────────────────────────────
//   bool _isMobileTab = true;

//   // ── Mobile flow ────────────────────────────────────────────────────────────
//   final _phoneController = TextEditingController();
//   final List<TextEditingController> _otpControllers =
//       List.generate(6, (_) => TextEditingController());
//   final List<FocusNode> _otpFocusNodes = List.generate(6, (_) => FocusNode());
//   bool _showOtp = false;

//   // ── Email flow ─────────────────────────────────────────────────────────────
//   final _emailController = TextEditingController();
//   final _passwordController = TextEditingController();
//   bool _obscurePassword = true;

//   bool _isLoading = false;

//   @override
//   void dispose() {
//     _phoneController.dispose();
//     _emailController.dispose();
//     _passwordController.dispose();
//     for (final c in _otpControllers) c.dispose();
//     for (final f in _otpFocusNodes) f.dispose();
//     super.dispose();
//   }

//   // ── Helpers ────────────────────────────────────────────────────────────────
//   void _goHome() => Navigator.pushReplacementNamed(context, AppRouter.home);

//   void _snack(String msg) =>
//       ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));

//   // ── Mobile actions ─────────────────────────────────────────────────────────
//   Future<void> _continueToOtp() async {
//     final phone = _phoneController.text.trim();
//     if (phone.length < 10) {
//       _snack('Enter a valid 10-digit mobile number');
//       return;
//     }

//     setState(() => _isLoading = true);

//     // The authService uses Provider pattern or singleton
//     final authService = AuthService();
//     final fullPhone = '+91$phone'; // Depending on what backend expects

//     // login() handles both backend check and MSG91 SDK
//     final success = await authService.login(fullPhone);

//     setState(() {
//       _isLoading = false;
//       if (success) {
//         _showOtp = true;
//         _snack('OTP sent successfully');
//       } else {
//         _snack(authService.error ?? 'Failed to send OTP');
//       }
//     });
//   }

//   Future<void> _verifyOtp() async {
//     final otp = _otpControllers.map((c) => c.text).join();
//     if (otp.length < 6) {
//       _snack('Please enter the 6-digit OTP');
//       return;
//     }

//     setState(() => _isLoading = true);

//     final authService = AuthService();
//     final fullPhone = '+91${_phoneController.text.trim()}';

//     // verifyOtp() handles both MSG91 SDK check and Backend Token Check
//     final success = await authService.verifyOtp(fullPhone, otp);

//     setState(() => _isLoading = false);

//     if (success) {
//       if (authService.userType == 'new') {
//         Navigator.pushNamed(context, AppRouter.register);
//       } else {
//         _goHome();
//       }
//     } else {
//       _snack(authService.error ?? 'Verification Failed');
//     }
//   }

//   // ── Email action ───────────────────────────────────────────────────────────
//   Future<void> _loginWithEmail() async {
//     final email = _emailController.text.trim();
//     final pass = _passwordController.text;

//     if (email.isEmpty || pass.isEmpty) {
//       _snack('Please enter both email/username and password');
//       return;
//     }

//     setState(() => _isLoading = true);
//     try {
//       final authService = AuthService();
//       await authService.loginWithPassword(email, pass);

//       setState(() => _isLoading = false);
//       _goHome();
//     } catch (e) {
//       setState(() => _isLoading = false);
//       _snack('Login Error: ${e.toString().replaceAll("Exception: ", "")}');
//     }
//   }

//   // ── OTP box ────────────────────────────────────────────────────────────────
//   Widget _otpBox(int index) {
//     return SizedBox(
//       width: 44,
//       height: 52,
//       child: TextField(
//         controller: _otpControllers[index],
//         focusNode: _otpFocusNodes[index],
//         textAlign: TextAlign.center,
//         keyboardType: TextInputType.number,
//         maxLength: 1,
//         inputFormatters: [FilteringTextInputFormatter.digitsOnly],
//         style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
//         decoration: InputDecoration(
//           counterText: '',
//           filled: true,
//           fillColor: Colors.white,
//           contentPadding: EdgeInsets.zero,
//           border: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(10),
//             borderSide: BorderSide(color: Colors.grey.shade300),
//           ),
//           enabledBorder: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(10),
//             borderSide: BorderSide(color: Colors.grey.shade300),
//           ),
//           focusedBorder: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(10),
//             borderSide: const BorderSide(color: Color(0xFFFF6A3D), width: 2),
//           ),
//         ),
//         onChanged: (val) {
//           if (val.isNotEmpty && index < 5) {
//             _otpFocusNodes[index + 1].requestFocus();
//           } else if (val.isEmpty && index > 0) {
//             _otpFocusNodes[index - 1].requestFocus();
//           }
//         },
//       ),
//     );
//   }

//   // ── Tab pill ───────────────────────────────────────────────────────────────
//   Widget _tabPill() {
//     return Container(
//       padding: const EdgeInsets.all(4),
//       decoration: BoxDecoration(
//         color: Colors.grey[200],
//         borderRadius: BorderRadius.circular(25),
//       ),
//       child: Row(
//         children: [
//           _tabItem(
//             icon: Icons.phone_android_rounded,
//             label: 'Mobile',
//             active: _isMobileTab,
//             onTap: () => setState(() {
//               _isMobileTab = true;
//               _showOtp = false;
//             }),
//           ),
//           _tabItem(
//             icon: Icons.email_outlined,
//             label: 'Email',
//             active: !_isMobileTab,
//             onTap: () => setState(() {
//               _isMobileTab = false;
//               _showOtp = false;
//             }),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _tabItem({
//     required IconData icon,
//     required String label,
//     required bool active,
//     required VoidCallback onTap,
//   }) {
//     return Expanded(
//       child: GestureDetector(
//         onTap: onTap,
//         child: AnimatedContainer(
//           duration: const Duration(milliseconds: 200),
//           padding: const EdgeInsets.symmetric(vertical: 9),
//           decoration: BoxDecoration(
//             color: active ? Colors.white : Colors.transparent,
//             borderRadius: BorderRadius.circular(25),
//             boxShadow: active
//                 ? [
//                     BoxShadow(
//                       color: Colors.black.withOpacity(0.08),
//                       blurRadius: 6,
//                       offset: const Offset(0, 2),
//                     )
//                   ]
//                 : [],
//           ),
//           child: Row(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               Icon(icon,
//                   size: 16,
//                   color: active ? const Color(0xFFFF6A3D) : Colors.grey),
//               const SizedBox(width: 6),
//               Text(
//                 label,
//                 style: TextStyle(
//                   fontSize: 13,
//                   fontWeight: active ? FontWeight.w600 : FontWeight.w400,
//                   color: active ? Colors.black87 : Colors.grey,
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   // ── Social button ──────────────────────────────────────────────────────────
//   Widget _socialButton({
//     required String label,
//     required String assetIcon,
//     required VoidCallback onTap,
//   }) {
//     return Expanded(
//       child: OutlinedButton(
//         onPressed: onTap,
//         style: OutlinedButton.styleFrom(
//           padding: const EdgeInsets.symmetric(vertical: 12),
//           side: BorderSide(color: Colors.grey.shade300),
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(10),
//           ),
//           backgroundColor: Colors.white,
//         ),
//         child: Row(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Image.asset(assetIcon,
//                 height: 18,
//                 width: 18,
//                 errorBuilder: (_, __, ___) => const SizedBox()),
//             const SizedBox(width: 8),
//             Text(
//               label,
//               style: const TextStyle(
//                 color: Colors.black87,
//                 fontWeight: FontWeight.w500,
//                 fontSize: 14,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   // ── Mobile form ────────────────────────────────────────────────────────────
//   Widget _mobileForm() {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         const Text(
//           'Mobile Number',
//           style: TextStyle(
//             fontSize: 13,
//             fontWeight: FontWeight.w500,
//             color: Colors.black87,
//           ),
//         ),
//         const SizedBox(height: 8),
//         TextField(
//           controller: _phoneController,
//           keyboardType: TextInputType.phone,
//           inputFormatters: [
//             FilteringTextInputFormatter.digitsOnly,
//             LengthLimitingTextInputFormatter(10),
//           ],
//           decoration: InputDecoration(
//             hintText: '98765 43210',
//             hintStyle: TextStyle(color: Colors.grey.shade400),
//             filled: true,
//             fillColor: Colors.white,
//             prefixIcon: Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 12),
//               child: Row(
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   const Icon(Icons.phone_android_rounded,
//                       size: 18, color: Colors.grey),
//                   const SizedBox(width: 6),
//                   Text('+91',
//                       style: TextStyle(
//                           color: Colors.grey.shade600,
//                           fontWeight: FontWeight.w500)),
//                   const SizedBox(width: 6),
//                   Container(width: 1, height: 20, color: Colors.grey.shade300),
//                 ],
//               ),
//             ),
//             contentPadding:
//                 const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
//             border: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(12),
//               borderSide: BorderSide(color: Colors.grey.shade300),
//             ),
//             enabledBorder: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(12),
//               borderSide: BorderSide(color: Colors.grey.shade300),
//             ),
//             focusedBorder: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(12),
//               borderSide:
//                   const BorderSide(color: Color(0xFFFF6A3D), width: 1.5),
//             ),
//           ),
//         ),
//         if (_showOtp) ...[
//           const SizedBox(height: 20),
//           const Text(
//             'Enter OTP',
//             style: TextStyle(
//                 fontSize: 13,
//                 fontWeight: FontWeight.w500,
//                 color: Colors.black87),
//           ),
//           const SizedBox(height: 4),
//           Text(
//             'Sent to +91 ${_phoneController.text}',
//             style: TextStyle(fontSize: 12, color: Colors.grey.shade500),
//           ),
//           const SizedBox(height: 12),
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: List.generate(6, (i) => _otpBox(i)),
//           ),
//           const SizedBox(height: 8),
//           Align(
//             alignment: Alignment.centerRight,
//             child: TextButton(
//               onPressed: () {},
//               child: const Text(
//                 'Resend OTP',
//                 style: TextStyle(color: Color(0xFFFF6A3D), fontSize: 13),
//               ),
//             ),
//           ),
//         ],
//       ],
//     );
//   }

//   // ── Email form ─────────────────────────────────────────────────────────────
//   Widget _emailForm() {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         const Text('Email Address',
//             style: TextStyle(
//                 fontSize: 13,
//                 fontWeight: FontWeight.w500,
//                 color: Colors.black87)),
//         const SizedBox(height: 8),
//         TextField(
//           controller: _emailController,
//           keyboardType: TextInputType.emailAddress,
//           decoration: InputDecoration(
//             hintText: 'test@gmail.com',
//             hintStyle: TextStyle(color: Colors.grey.shade400),
//             filled: true,
//             fillColor: Colors.white,
//             prefixIcon:
//                 const Icon(Icons.email_outlined, size: 18, color: Colors.grey),
//             contentPadding:
//                 const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
//             border: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(12),
//               borderSide: BorderSide(color: Colors.grey.shade300),
//             ),
//             enabledBorder: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(12),
//               borderSide: BorderSide(color: Colors.grey.shade300),
//             ),
//             focusedBorder: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(12),
//               borderSide:
//                   const BorderSide(color: Color(0xFFFF6A3D), width: 1.5),
//             ),
//           ),
//         ),
//         const SizedBox(height: 14),
//         const Text('Password',
//             style: TextStyle(
//                 fontSize: 13,
//                 fontWeight: FontWeight.w500,
//                 color: Colors.black87)),
//         const SizedBox(height: 8),
//         TextField(
//           controller: _passwordController,
//           obscureText: _obscurePassword,
//           decoration: InputDecoration(
//             hintText: '••••••••',
//             hintStyle: TextStyle(color: Colors.grey.shade400),
//             filled: true,
//             fillColor: Colors.white,
//             prefixIcon:
//                 const Icon(Icons.lock_outline, size: 18, color: Colors.grey),
//             suffixIcon: IconButton(
//               icon: Icon(
//                 _obscurePassword
//                     ? Icons.visibility_off_outlined
//                     : Icons.visibility_outlined,
//                 size: 18,
//                 color: Colors.grey,
//               ),
//               onPressed: () =>
//                   setState(() => _obscurePassword = !_obscurePassword),
//             ),
//             contentPadding:
//                 const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
//             border: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(12),
//               borderSide: BorderSide(color: Colors.grey.shade300),
//             ),
//             enabledBorder: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(12),
//               borderSide: BorderSide(color: Colors.grey.shade300),
//             ),
//             focusedBorder: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(12),
//               borderSide:
//                   const BorderSide(color: Color(0xFFFF6A3D), width: 1.5),
//             ),
//           ),
//         ),
//         Align(
//           alignment: Alignment.centerRight,
//           child: TextButton(
//             onPressed: () {
//               // Forgot password logic: typically navigates to a screen requesting phone number
//               _snack(
//                   'Please contact support or use OTP login to reset password');
//             },
//             child: const Text('Forgot Password?',
//                 style: TextStyle(color: Color(0xFFFF6A3D), fontSize: 13)),
//           ),
//         ),
//       ],
//     );
//   }

//   // ── Build ──────────────────────────────────────────────────────────────────
//   @override
//   Widget build(BuildContext context) {
//     final buttonLabel = _isMobileTab
//         ? (_showOtp ? 'Verify OTP' : 'Continue to OTP  ›')
//         : 'Login';
//     final buttonAction = _isMobileTab
//         ? (_showOtp ? _verifyOtp : _continueToOtp)
//         : _loginWithEmail;

//     return Scaffold(
//       backgroundColor: const Color(0xFFF5F3F0),
//       body: SafeArea(
//         child: SingleChildScrollView(
//           padding: const EdgeInsets.symmetric(horizontal: 24),
//           child: Column(
//             children: [
//               const SizedBox(height: 30),

//               // Logo
//               ClipRRect(
//                 borderRadius: BorderRadius.circular(12),
//                 child: Image.asset(
//                   'assets/images/logo.jpeg',
//                   height: 72,
//                   width: 72,
//                   fit: BoxFit.cover,
//                   errorBuilder: (_, __, ___) => Container(
//                     height: 72,
//                     width: 72,
//                     decoration: BoxDecoration(
//                       color: const Color(0xFFFF6A3D).withOpacity(0.15),
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                     child: const Icon(Icons.store,
//                         color: Color(0xFFFF6A3D), size: 40),
//                   ),
//                 ),
//               ),

//               const SizedBox(height: 16),

//               const Text(
//                 'Welcome to BhagvatiARTS',
//                 style: TextStyle(
//                     fontSize: 20,
//                     fontWeight: FontWeight.bold,
//                     color: Colors.black87),
//               ),

//               const SizedBox(height: 6),

//               Text(
//                 'Your one-stop destination for wholesale\ndecor and premium items.',
//                 textAlign: TextAlign.center,
//                 style: TextStyle(
//                     fontSize: 13, color: Colors.grey.shade500, height: 1.5),
//               ),

//               const SizedBox(height: 28),

//               // Tab switcher
//               _tabPill(),

//               const SizedBox(height: 24),

//               // Form
//               AnimatedSwitcher(
//                 duration: const Duration(milliseconds: 250),
//                 child: _isMobileTab ? _mobileForm() : _emailForm(),
//               ),

//               const SizedBox(height: 24),

//               // CTA button
//               SizedBox(
//                 width: double.infinity,
//                 height: 50,
//                 child: ElevatedButton(
//                   onPressed: _isLoading ? null : buttonAction,
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: const Color(0xFFFF6A3D),
//                     foregroundColor: Colors.white,
//                     elevation: 2,
//                     shadowColor: const Color(0xFFFF6A3D).withOpacity(0.4),
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(25),
//                     ),
//                   ),
//                   child: _isLoading
//                       ? const SizedBox(
//                           height: 20,
//                           width: 20,
//                           child: CircularProgressIndicator(
//                               color: Colors.white, strokeWidth: 2),
//                         )
//                       : Text(
//                           buttonLabel,
//                           style: const TextStyle(
//                               fontSize: 15, fontWeight: FontWeight.w600),
//                         ),
//                 ),
//               ),

//               const SizedBox(height: 24),

//               // Divider
//               Row(
//                 children: [
//                   Expanded(child: Divider(color: Colors.grey.shade300)),
//                   Padding(
//                     padding: const EdgeInsets.symmetric(horizontal: 12),
//                     child: Text(
//                       'OR CONNECT WITH',
//                       style: TextStyle(
//                           fontSize: 11,
//                           color: Colors.grey.shade400,
//                           letterSpacing: 0.5),
//                     ),
//                   ),
//                   Expanded(child: Divider(color: Colors.grey.shade300)),
//                 ],
//               ),

//               const SizedBox(height: 16),

//               // Social buttons
//               Row(
//                 children: [
//                   _socialButton(
//                     label: 'Google',
//                     assetIcon: 'assets/google.png',
//                     onTap: () => _snack('Google login coming soon'),
//                   ),
//                   const SizedBox(width: 12),
//                   _socialButton(
//                     label: 'Apple',
//                     assetIcon: 'assets/apple.png',
//                     onTap: () => _snack('Apple login coming soon'),
//                   ),
//                 ],
//               ),

//               const SizedBox(height: 24),

//               // Join now
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   Text(
//                     'New to BhagvatiARTS? ',
//                     style: TextStyle(color: Colors.grey.shade500, fontSize: 13),
//                   ),
//                   GestureDetector(
//                     onTap: () {
//                       Navigator.pushNamed(context, AppRouter.register);
//                     },
//                     child: const Text(
//                       'Join now',
//                       style: TextStyle(
//                         color: Color(0xFFFF6A3D),
//                         fontWeight: FontWeight.w600,
//                         fontSize: 13,
//                       ),
//                     ),
//                   ),
//                 ],
//               ),

//               const SizedBox(height: 12),

//               // Footer
//               Row(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Icon(Icons.info_outline,
//                       size: 12, color: Colors.grey.shade400),
//                   const SizedBox(width: 5),
//                   Expanded(
//                     child: Text(
//                       'By continuing, you agree to our Terms of Service and Privacy Policy. '
//                       'Wholesale accounts are subject to GST verification.',
//                       style: TextStyle(
//                           fontSize: 10,
//                           color: Colors.grey.shade400,
//                           height: 1.5),
//                     ),
//                   ),
//                 ],
//               ),

//               const SizedBox(height: 20),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

import 'package:bhagvati_arts/core/services/auth_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:bhagvati_arts/core/routing/app_router.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  // ── Singleton AuthService ──────────────────────────────────────────────────
  final _authService = AuthService();

  // ── Tab state ──────────────────────────────────────────────────────────────
  bool _isMobileTab = true;

  // ── Mobile flow ────────────────────────────────────────────────────────────
  final _phoneController = TextEditingController();
  final List<TextEditingController> _otpControllers =
      List.generate(6, (_) => TextEditingController());
  final List<FocusNode> _otpFocusNodes = List.generate(6, (_) => FocusNode());
  bool _showOtp = false;

  // ── Email flow ─────────────────────────────────────────────────────────────
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;

  bool _isLoading = false;

  @override
  void dispose() {
    _phoneController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    for (final c in _otpControllers) c.dispose();
    for (final f in _otpFocusNodes) f.dispose();
    super.dispose();
  }

  // ── Helpers ────────────────────────────────────────────────────────────────
  void _goHome() {
    if (!mounted) return;
    Navigator.pushReplacementNamed(context, AppRouter.home);
  }

  void _snack(String msg) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(msg),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      ),
    );
  }

  void _setLoading(bool val) {
    if (mounted) setState(() => _isLoading = val);
  }

  // ── OTP paste support ──────────────────────────────────────────────────────
  // Fills all 6 OTP boxes when user pastes a 6-digit code
  void _handleOtpPaste(String value, int index) {
    // Strip non-digits
    final digits = value.replaceAll(RegExp(r'[^0-9]'), '');

    if (digits.length > 1) {
      // ✅ Paste detected — distribute digits across boxes
      final pasteFrom = 0; // Always fill from first box on paste
      for (int i = 0; i < 6; i++) {
        final charIndex = i - pasteFrom;
        if (charIndex >= 0 && charIndex < digits.length) {
          _otpControllers[i].text = digits[charIndex];
        }
      }
      // Move focus to last filled box or box after last filled
      final lastFilled = (digits.length - 1).clamp(0, 5);
      _otpFocusNodes[lastFilled].requestFocus();
      setState(() {});
    } else {
      // Normal single-digit input
      if (value.isNotEmpty && index < 5) {
        _otpFocusNodes[index + 1].requestFocus();
      } else if (value.isEmpty && index > 0) {
        _otpFocusNodes[index - 1].requestFocus();
      }
    }
  }

  // ── Mobile actions ─────────────────────────────────────────────────────────
  Future<void> _continueToOtp() async {
    final phone = _phoneController.text.trim();
    if (phone.length < 10) {
      _snack('Enter a valid 10-digit mobile number');
      return;
    }

    _setLoading(true);

    // AuthService.login() handles:
    // 1. Backend check (/send-otp) with 10-digit phone
    // 2. MSG91 SDK sendOTP with 91XXXXXXXXXX
    final success = await _authService.login(phone);

    _setLoading(false);

    if (success) {
      setState(() => _showOtp = true);
      _snack('OTP sent to +91 $phone');
    } else {
      _snack(_authService.error ?? 'Failed to send OTP. Try again.');
    }
  }

  Future<void> _verifyOtp() async {
    final otp = _otpControllers.map((c) => c.text.trim()).join();
    if (otp.length < 6) {
      _snack('Please enter the complete 6-digit OTP');
      return;
    }

    _setLoading(true);

    final phone = _phoneController.text.trim();

    // AuthService.verifyOtp() handles:
    // 1. MSG91 SDK verifyOTP
    // 2. Backend /verify-otp with 10-digit phone (normalized internally)
    // 3. Sets _userType = 'new' or 'user'
    final success = await _authService.verifyOtp(phone, otp);

    _setLoading(false);

    if (!mounted) return;

    if (success) {
      // ✅ FIX: userType is set by AuthService — single source of truth
      if (_authService.userType == 'new') {
        Navigator.pushNamed(context, AppRouter.register);
      } else {
        _goHome();
      }
    } else {
      _snack(_authService.error ?? 'OTP verification failed. Try again.');
    }
  }

  Future<void> _resendOtp() async {
    final phone = _phoneController.text.trim();
    if (phone.length < 10) return;

    _setLoading(true);

    // Try retryOtp first (uses existing reqId session)
    // Falls back to full login() if session expired
    final success = await _authService.retryOtp();

    _setLoading(false);

    if (success) {
      // Clear existing OTP boxes
      for (final c in _otpControllers) c.clear();
      _otpFocusNodes[0].requestFocus();
      _snack('OTP resent to +91 $phone');
    } else {
      _snack(_authService.error ?? 'Failed to resend OTP');
    }
  }

  // ── Email action ───────────────────────────────────────────────────────────
  Future<void> _loginWithEmail() async {
    final username = _emailController.text.trim();
    final pass = _passwordController.text;

    if (username.isEmpty || pass.isEmpty) {
      _snack('Please enter both email/username and password');
      return;
    }

    _setLoading(true);
    try {
      await _authService.loginWithPassword(username, pass);
      _setLoading(false);
      _goHome();
    } catch (e) {
      _setLoading(false);
      _snack(e.toString().replaceAll('Exception: ', ''));
    }
  }

  // ── OTP box ────────────────────────────────────────────────────────────────
  Widget _otpBox(int index) {
    return SizedBox(
      width: 44,
      height: 52,
      child: TextField(
        controller: _otpControllers[index],
        focusNode: _otpFocusNodes[index],
        textAlign: TextAlign.center,
        keyboardType: TextInputType.number,
        maxLength: 6, // ✅ Allow 6 chars so paste works (trimmed in onChanged)
        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        decoration: InputDecoration(
          counterText: '',
          filled: true,
          fillColor: Colors.white,
          contentPadding: EdgeInsets.zero,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide(color: Colors.grey.shade300),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide(color: Colors.grey.shade300),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(color: Color(0xFFFF6A3D), width: 2),
          ),
        ),
        onChanged: (val) => _handleOtpPaste(val, index),
      ),
    );
  }

  // ── Tab pill ───────────────────────────────────────────────────────────────
  Widget _tabPill() {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(25),
      ),
      child: Row(
        children: [
          _tabItem(
            icon: Icons.phone_android_rounded,
            label: 'Mobile',
            active: _isMobileTab,
            onTap: () => setState(() {
              _isMobileTab = true;
              _showOtp = false;
            }),
          ),
          _tabItem(
            icon: Icons.email_outlined,
            label: 'Email',
            active: !_isMobileTab,
            onTap: () => setState(() {
              _isMobileTab = false;
              _showOtp = false;
            }),
          ),
        ],
      ),
    );
  }

  Widget _tabItem({
    required IconData icon,
    required String label,
    required bool active,
    required VoidCallback onTap,
  }) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(vertical: 9),
          decoration: BoxDecoration(
            color: active ? Colors.white : Colors.transparent,
            borderRadius: BorderRadius.circular(25),
            boxShadow: active
                ? [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.08),
                      blurRadius: 6,
                      offset: const Offset(0, 2),
                    ),
                  ]
                : [],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: 16,
                color: active ? const Color(0xFFFF6A3D) : Colors.grey,
              ),
              const SizedBox(width: 6),
              Text(
                label,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: active ? FontWeight.w600 : FontWeight.w400,
                  color: active ? Colors.black87 : Colors.grey,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ── Social button ──────────────────────────────────────────────────────────
  Widget _socialButton({
    required String label,
    required String assetIcon,
    required VoidCallback onTap,
  }) {
    return Expanded(
      child: OutlinedButton(
        onPressed: onTap,
        style: OutlinedButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 12),
          side: BorderSide(color: Colors.grey.shade300),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          backgroundColor: Colors.white,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              assetIcon,
              height: 18,
              width: 18,
              errorBuilder: (_, __, ___) => const SizedBox(),
            ),
            const SizedBox(width: 8),
            Text(
              label,
              style: const TextStyle(
                color: Colors.black87,
                fontWeight: FontWeight.w500,
                fontSize: 14,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ── Mobile form ────────────────────────────────────────────────────────────
  Widget _mobileForm() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Mobile Number',
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w500,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: _phoneController,
          keyboardType: TextInputType.phone,
          inputFormatters: [
            FilteringTextInputFormatter.digitsOnly,
            LengthLimitingTextInputFormatter(10),
          ],
          decoration: InputDecoration(
            hintText: '98765 43210',
            hintStyle: TextStyle(color: Colors.grey.shade400),
            filled: true,
            fillColor: Colors.white,
            prefixIcon: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.phone_android_rounded,
                    size: 18,
                    color: Colors.grey,
                  ),
                  const SizedBox(width: 6),
                  Text(
                    '+91',
                    style: TextStyle(
                      color: Colors.grey.shade600,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(width: 6),
                  Container(
                    width: 1,
                    height: 20,
                    color: Colors.grey.shade300,
                  ),
                ],
              ),
            ),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 14,
            ),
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
                color: Color(0xFFFF6A3D),
                width: 1.5,
              ),
            ),
          ),
        ),
        if (_showOtp) ...[
          const SizedBox(height: 20),
          const Text(
            'Enter OTP',
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w500,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Sent to +91 ${_phoneController.text}',
            style: TextStyle(fontSize: 12, color: Colors.grey.shade500),
          ),
          const SizedBox(height: 4),
          // ✅ Paste hint label
          Text(
            'You can also long-press any box to paste the OTP.',
            style: TextStyle(fontSize: 11, color: Colors.grey.shade400),
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: List.generate(6, (i) => _otpBox(i)),
          ),
          const SizedBox(height: 8),
          Align(
            alignment: Alignment.centerRight,
            child: TextButton(
              onPressed: _isLoading ? null : _resendOtp, // ✅ Wired to resend
              child: const Text(
                'Resend OTP',
                style: TextStyle(color: Color(0xFFFF6A3D), fontSize: 13),
              ),
            ),
          ),
        ],
      ],
    );
  }

  // ── Email form ─────────────────────────────────────────────────────────────
  Widget _emailForm() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Email / Username',
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w500,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: _emailController,
          keyboardType: TextInputType.emailAddress,
          decoration: InputDecoration(
            hintText: 'test@gmail.com or username',
            hintStyle: TextStyle(color: Colors.grey.shade400),
            filled: true,
            fillColor: Colors.white,
            prefixIcon: const Icon(
              Icons.email_outlined,
              size: 18,
              color: Colors.grey,
            ),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 14,
            ),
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
                color: Color(0xFFFF6A3D),
                width: 1.5,
              ),
            ),
          ),
        ),
        const SizedBox(height: 14),
        const Text(
          'Password',
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w500,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: _passwordController,
          obscureText: _obscurePassword,
          decoration: InputDecoration(
            hintText: '••••••••',
            hintStyle: TextStyle(color: Colors.grey.shade400),
            filled: true,
            fillColor: Colors.white,
            prefixIcon: const Icon(
              Icons.lock_outline,
              size: 18,
              color: Colors.grey,
            ),
            suffixIcon: IconButton(
              icon: Icon(
                _obscurePassword
                    ? Icons.visibility_off_outlined
                    : Icons.visibility_outlined,
                size: 18,
                color: Colors.grey,
              ),
              onPressed: () =>
                  setState(() => _obscurePassword = !_obscurePassword),
            ),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 14,
            ),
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
                color: Color(0xFFFF6A3D),
                width: 1.5,
              ),
            ),
          ),
        ),
        Align(
          alignment: Alignment.centerRight,
          child: TextButton(
            onPressed: () => _snack(
              'Please use OTP login or contact support to reset your password.',
            ),
            child: const Text(
              'Forgot Password?',
              style: TextStyle(color: Color(0xFFFF6A3D), fontSize: 13),
            ),
          ),
        ),
      ],
    );
  }

  // ── Build ──────────────────────────────────────────────────────────────────
  @override
  Widget build(BuildContext context) {
    final buttonLabel = _isMobileTab
        ? (_showOtp ? 'Verify OTP' : 'Continue to OTP  ›')
        : 'Login';

    final buttonAction = _isMobileTab
        ? (_showOtp ? _verifyOtp : _continueToOtp)
        : _loginWithEmail;

    return Scaffold(
      backgroundColor: const Color(0xFFF5F3F0),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            children: [
              const SizedBox(height: 30),

              // ── Logo ──────────────────────────────────────────────────────
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.asset(
                  'assets/images/logo.jpeg',
                  height: 72,
                  width: 72,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Container(
                    height: 72,
                    width: 72,
                    decoration: BoxDecoration(
                      color: const Color(0xFFFF6A3D).withOpacity(0.15),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(
                      Icons.store,
                      color: Color(0xFFFF6A3D),
                      size: 40,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 16),

              const Text(
                'Welcome to BhagvatiARTS',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),

              const SizedBox(height: 6),

              Text(
                'Your one-stop destination for wholesale\ndecor and premium items.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 13,
                  color: Colors.grey.shade500,
                  height: 1.5,
                ),
              ),

              const SizedBox(height: 28),

              // ── Tab switcher ──────────────────────────────────────────────
              _tabPill(),

              const SizedBox(height: 24),

              // ── Form (animated switch) ────────────────────────────────────
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 250),
                transitionBuilder: (child, animation) => FadeTransition(
                  opacity: animation,
                  child: child,
                ),
                child: KeyedSubtree(
                  key: ValueKey(_isMobileTab),
                  child: _isMobileTab ? _mobileForm() : _emailForm(),
                ),
              ),

              const SizedBox(height: 24),

              // ── CTA button ────────────────────────────────────────────────
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: _isLoading ? null : buttonAction,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFFF6A3D),
                    foregroundColor: Colors.white,
                    disabledBackgroundColor:
                        const Color(0xFFFF6A3D).withOpacity(0.6),
                    elevation: 2,
                    shadowColor: const Color(0xFFFF6A3D).withOpacity(0.4),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(25),
                    ),
                  ),
                  child: _isLoading
                      ? const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(
                            color: Colors.white,
                            strokeWidth: 2,
                          ),
                        )
                      : Text(
                          buttonLabel,
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                ),
              ),

              const SizedBox(height: 24),

              // ── Divider ───────────────────────────────────────────────────
              Row(
                children: [
                  Expanded(child: Divider(color: Colors.grey.shade300)),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child: Text(
                      'OR CONNECT WITH',
                      style: TextStyle(
                        fontSize: 11,
                        color: Colors.grey.shade400,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ),
                  Expanded(child: Divider(color: Colors.grey.shade300)),
                ],
              ),

              const SizedBox(height: 16),

              // ── Social buttons ────────────────────────────────────────────
              Row(
                children: [
                  _socialButton(
                    label: 'Google',
                    assetIcon: 'assets/google.png',
                    onTap: () => _snack('Google login coming soon'),
                  ),
                  const SizedBox(width: 12),
                  _socialButton(
                    label: 'Apple',
                    assetIcon: 'assets/apple.png',
                    onTap: () => _snack('Apple login coming soon'),
                  ),
                ],
              ),

              const SizedBox(height: 24),

              // ── Join now ──────────────────────────────────────────────────
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'New to BhagvatiARTS? ',
                    style: TextStyle(
                      color: Colors.grey.shade500,
                      fontSize: 13,
                    ),
                  ),
                  GestureDetector(
                    onTap: () =>
                        Navigator.pushNamed(context, AppRouter.register),
                    child: const Text(
                      'Join now',
                      style: TextStyle(
                        color: Color(0xFFFF6A3D),
                        fontWeight: FontWeight.w600,
                        fontSize: 13,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              // ── Footer ────────────────────────────────────────────────────
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.info_outline,
                    size: 12,
                    color: Colors.grey.shade400,
                  ),
                  const SizedBox(width: 5),
                  Expanded(
                    child: Text(
                      'By continuing, you agree to our Terms of Service and '
                      'Privacy Policy. Wholesale accounts are subject to GST verification.',
                      style: TextStyle(
                        fontSize: 10,
                        color: Colors.grey.shade400,
                        height: 1.5,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
