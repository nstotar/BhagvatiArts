// import 'dart:convert';
// import 'package:http/http.dart' as http;
// import 'package:flutter_dotenv/flutter_dotenv.dart';
// import 'package:flutter/foundation.dart';
// import 'package:flutter_secure_storage/flutter_secure_storage.dart';
// import 'package:sendotp_flutter_sdk/sendotp_flutter_sdk.dart' as msg91;
// import 'package:bhagvati_arts/core/utils/shared_prefs.dart';
// import 'package:bhagvati_arts/core/constants/storage_keys.dart';

// /// Centralized service for User Authentication and Creation API calls.
// class AuthService extends ChangeNotifier {
//   // Update this to match your environment variables or production server
//   static String get baseUrl => dotenv.env['API_BASE_URL'] ?? '';

//   // Storage and state variables
//   final FlutterSecureStorage secureStorage = const FlutterSecureStorage();

//   bool _isLoading = false;
//   String? _error;
//   bool _isLoggedIn = false;
//   String? _phone;
//   String? _reqId;
//   String? _userType;
//   String? _accessToken;
//   String? _role;
//   String? _username;
//   String? _driverId;

//   // Configuration for MSG91 SDK
//   static const String _widgetId =
//       '356b646b3451333332303237'; // Default from user
//   static const String _authToken =
//       '476387T5hAUVO1QqE6912d88eP1'; // Default from user

//   bool get isLoading => _isLoading;
//   String? get error => _error;
//   bool get isLoggedIn => _isLoggedIn;
//   String? get phone => _phone;
//   String? get userType => _userType;
//   String? get accessToken => _accessToken;

//   // Singleton pattern for global access if needed, or instantiate manually
//   static final AuthService _instance = AuthService._internal();
//   factory AuthService() => _instance;

//   AuthService._internal() {
//     _initialize();
//   }

//   Future<void> _initialize() async {
//     try {
//       // Initialize MSG91 SDK
//       msg91.OTPWidget.initializeWidget(_widgetId, _authToken);
//       if (kDebugMode) print('✅ MSG91 OTP Widget initialized');
//     } catch (e) {
//       if (kDebugMode) print('❌ OTPWidget init error: $e');
//     }

//     // Load stored values
//     _isLoggedIn = (await secureStorage.read(key: 'is_logged_in')) == 'true';
//     _phone = await secureStorage.read(key: StorageKeys.phone);
//     _userType = await secureStorage.read(key: StorageKeys.userType);
//     _accessToken = await secureStorage.read(key: 'access_token');

//     notifyListeners();
//   }

//   static String _normalizePhone(String raw) {
//     final digits = raw.replaceAll(RegExp(r'[^0-9]'), '');
//     if (digits.startsWith('91')) return digits;
//     if (digits.length == 10) return '91$digits';
//     return digits;
//   }

//   Future<void> _clearAuthData() async {
//     await secureStorage.delete(key: StorageKeys.phone);
//     await secureStorage.delete(key: 'otp_req_id');
//     await secureStorage.delete(key: StorageKeys.userType);
//     await secureStorage.delete(key: 'access_token');
//     await secureStorage.write(key: 'is_logged_in', value: 'false');

//     try {
//       await SharedPrefs.remove(StorageKeys.userType);
//     } catch (e) {
//       if (kDebugMode) print('⚠️ Error clearing SharedPrefs: $e');
//     }

//     _phone = null;
//     _reqId = null;
//     _userType = null;
//     _accessToken = null;
//     _isLoggedIn = false;
//   }

//   Future<void> _clearOtpSession() async {
//     await secureStorage.delete(key: 'otp_req_id');
//     _reqId = null;
//     notifyListeners();
//   }

//   // ── Login with Username/Password ──────────────────────────────────────────
//   Future<Map<String, dynamic>> loginWithPassword(
//       String username, String password) async {
//     _isLoading = true;
//     _error = null;
//     notifyListeners();

//     try {
//       final uri = Uri.parse('$baseUrl/login/customer/login');
//       final response = await http.post(
//         uri,
//         headers: {'Content-Type': 'application/json'},
//         body: jsonEncode({
//           'username': username,
//           'password': password,
//         }),
//       );

//       if (response.statusCode >= 200 && response.statusCode < 300) {
//         final data = jsonDecode(response.body);

//         _accessToken = data['token'];
//         _phone = data['ph_no'];
//         _userType = data['type'];
//         _role = data['role'];
//         _username = data['username'];
//         _driverId = data['id'];

//         if (_accessToken != null) {
//           await secureStorage.write(key: 'access_token', value: _accessToken!);
//           await secureStorage.write(key: 'is_logged_in', value: 'true');

//           if (_phone != null) {
//             await secureStorage.write(key: StorageKeys.phone, value: _phone!);
//             await SharedPrefs.setString(StorageKeys.phone, _phone!);
//           }
//           if (_userType != null) {
//             await secureStorage.write(
//                 key: StorageKeys.userType, value: _userType!);
//             await SharedPrefs.setString(StorageKeys.userType, _userType!);
//           }
//           if (_driverId != null) {
//             await SharedPrefs.setString(StorageKeys.driverId, _driverId!);
//           }

//           _isLoggedIn = true;
//         }

//         _isLoading = false;
//         notifyListeners();
//         return data;
//       } else {
//         final error = jsonDecode(response.body);
//         _error = error['message'] ?? 'Login failed';
//         _isLoading = false;
//         notifyListeners();
//         throw Exception(_error);
//       }
//     } catch (e) {
//       _isLoading = false;
//       _error = e.toString();
//       notifyListeners();
//       rethrow;
//     }
//   }

//   // ── Send OTP (combines backend check and MSG91 SDK) ───────────────────────
//   Future<bool> login(String rawPhone) async {
//     _isLoading = true;
//     _error = null;
//     notifyListeners();

//     try {
//       await _clearOtpSession();
//       final normalized = _normalizePhone(rawPhone);

//       // 1. Check with backend
//       try {
//         final uri = Uri.parse('$baseUrl/login/customer/send-otp');
//         final response = await http.post(
//           uri,
//           headers: {'Content-Type': 'application/json', 'x-platform': 'mobile'},
//           body: jsonEncode({'ph_no': rawPhone}),
//         );

//         if (response.statusCode == 200) {
//           final data = jsonDecode(response.body);
//           _userType = data['type']?.toString();
//           if (_userType != null) {
//             await secureStorage.write(
//                 key: StorageKeys.userType, value: _userType!);
//           }
//         } else {
//           _userType = 'new';
//           await secureStorage.write(
//               key: StorageKeys.userType, value: _userType!);
//         }
//       } catch (e) {
//         if (kDebugMode) print('Backend API error: $e');
//         _userType = 'new';
//         await secureStorage.write(key: StorageKeys.userType, value: _userType!);
//       }

//       // 2. Send SMS using MSG91 SDK
//       final response = await msg91.OTPWidget.sendOTP({
//         'identifier': normalized,
//       });

//       if (response == null) {
//         _isLoading = false;
//         _error = 'No response from MSG91. Please try again.';
//         notifyListeners();
//         return false;
//       }

//       final map = Map<String, dynamic>.from(response.cast<String, dynamic>());

//       if (map['type'] == 'error' || map['error'] != null) {
//         _isLoading = false;
//         _error = map['message']?.toString() ??
//             map['error']?.toString() ??
//             'Failed to send OTP';
//         notifyListeners();
//         return false;
//       }

//       String? reqId;
//       if (map['type'] == 'success') {
//         reqId = map['message']?.toString();
//       } else {
//         final fallbackFields = ['reqId', 'requestId', 'request_id'];
//         for (var field in fallbackFields) {
//           if (map[field] != null && map[field].toString().isNotEmpty) {
//             reqId = map[field].toString();
//             break;
//           }
//         }
//       }

//       if (reqId == null || reqId.isEmpty) {
//         _isLoading = false;
//         _error = 'MSG91 configuration issue.';
//         notifyListeners();
//         return false;
//       }

//       _reqId = reqId;
//       _phone = rawPhone; // Store original

//       await secureStorage.write(key: StorageKeys.phone, value: _phone!);
//       await secureStorage.write(key: 'otp_req_id', value: _reqId!);

//       _isLoading = false;
//       notifyListeners();
//       return true;
//     } catch (e) {
//       _isLoading = false;
//       _error = 'Network error: $e';
//       notifyListeners();
//       return false;
//     }
//   }

//   // ── Verify OTP (MSG91 SDK + Backend) ───────────────────────────────────────
//   Future<bool> verifyOtp(String phone, String otp) async {
//     _isLoading = true;
//     _error = null;
//     notifyListeners();

//     try {
//       _reqId ??= await secureStorage.read(key: 'otp_req_id');

//       if (_reqId == null || _reqId!.isEmpty) {
//         _isLoading = false;
//         _error = 'Session expired. Request OTP again.';
//         notifyListeners();
//         return false;
//       }

//       // 1. Verify with MSG91 SDK
//       final response = await msg91.OTPWidget.verifyOTP({
//         'reqId': _reqId!,
//         'otp': otp,
//       });

//       if (response == null) {
//         _isLoading = false;
//         _error = 'Invalid MSG91 response.';
//         notifyListeners();
//         return false;
//       }

//       final map = Map<String, dynamic>.from(response.cast<String, dynamic>());

//       final success = map['type'] == 'success' ||
//           (map['message']?.toString().toLowerCase().contains('success') ??
//               false);

//       if (!success) {
//         _isLoading = false;
//         _error = map['message']?.toString() ?? 'Invalid OTP.';
//         notifyListeners();
//         return false;
//       }

//       await _clearOtpSession();

//       // Ensure phone is saved across
//       if (phone.isNotEmpty) {
//         _phone = phone;
//         await SharedPrefs.setString(StorageKeys.phone, phone);
//       }

//       // If the user is definitively known as new, we bypass the backend verify-otp step
//       // since they don't have an account to log into yet. MSG91 already verified their number.
//       if (_userType == 'new') {
//         _isLoading = false;
//         notifyListeners();
//         return true;
//       }

//       // 2. Call backend Verify OTP
//       final uri = Uri.parse('$baseUrl/login/customer/verify-otp');
//       final backendResponse = await http.post(
//         uri,
//         headers: {'Content-Type': 'application/json', 'x-platform': 'mobile'},
//         body: jsonEncode({
//           'ph_no': phone,
//           'otp': otp,
//         }),
//       );

//       if (backendResponse.statusCode == 200) {
//         final data = jsonDecode(backendResponse.body);

//         _accessToken = data['token']?.toString();
//         final driverId = data['id']?.toString();
//         final type = data['type']?.toString();

//         if (_accessToken != null) {
//           await secureStorage.write(key: 'access_token', value: _accessToken!);
//         }

//         if (driverId != null) {
//           await SharedPrefs.setString(StorageKeys.driverId, driverId);
//         }

//         if (type != null) {
//           _userType = type;
//           await SharedPrefs.setString(StorageKeys.userType, type);
//         }

//         await secureStorage.write(key: 'is_logged_in', value: 'true');
//         _isLoggedIn = true;

//         _isLoading = false;
//         notifyListeners();
//         return true;
//       } else {
//         _isLoading = false;
//         try {
//           final errData = jsonDecode(backendResponse.body);
//           _error = errData['message'] ??
//               'Backend verification failed: ${backendResponse.statusCode}';
//         } catch (_) {
//           _error =
//               'Backend validation failed: HTTP ${backendResponse.statusCode}';
//         }
//         notifyListeners();
//         return false;
//       }
//     } catch (e) {
//       _isLoading = false;
//       _error = e.toString();
//       notifyListeners();
//       return false;
//     }
//   }

//   // ── Retry OTP ─────────────────────────────────────────────────────────────
//   Future<bool> retryOtp({int? retryChannel}) async {
//     try {
//       _reqId ??= await secureStorage.read(key: 'otp_req_id');
//       if (_reqId == null || _reqId!.isEmpty) {
//         if (_phone != null && _phone!.isNotEmpty) {
//           return await login(_phone!);
//         }
//         _error = 'Session expired. Request OTP again.';
//         notifyListeners();
//         return false;
//       }

//       final Map<String, dynamic> body = {'reqId': _reqId!};
//       if (retryChannel != null) body['retryChannel'] = retryChannel;

//       await msg91.OTPWidget.retryOTP(body);
//       return true;
//     } catch (e) {
//       if (_phone != null && _phone!.isNotEmpty) {
//         return await login(_phone!);
//       }
//       return false;
//     }
//   }

//   Future<void> logout() async {
//     await _clearAuthData();
//     notifyListeners();
//   }

//   // ── Reset Password (Forgot Password) ──────────────────────────────────────
//   Future<void> resetPassword(String phoneNumber, String newPassword) async {
//     final uri = Uri.parse('$baseUrl/login/customer/forgot-password');
//     final response = await http.post(
//       uri,
//       headers: {'Content-Type': 'application/json'},
//       body: jsonEncode({
//         'ph_no': phoneNumber,
//         'password': newPassword,
//       }),
//     );

//     if (response.statusCode < 200 || response.statusCode >= 300) {
//       final error = jsonDecode(response.body);
//       throw Exception(error['message'] ?? 'Failed to reset password');
//     }
//   }
// }

import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:sendotp_flutter_sdk/sendotp_flutter_sdk.dart' as msg91;
import 'package:bhagvati_arts/core/utils/shared_prefs.dart';
import 'package:bhagvati_arts/core/constants/storage_keys.dart';

/// Centralized service for User Authentication and Creation API calls.
class AuthService extends ChangeNotifier {
  static String get baseUrl => dotenv.env['API_BASE_URL'] ?? '';

  final FlutterSecureStorage secureStorage = const FlutterSecureStorage();

  bool _isLoading = false;
  String? _error;
  bool _isLoggedIn = false;
  String? _phone;
  String? _reqId;
  String? _userType;
  String? _accessToken;
  String? _role;
  String? _username;
  String? _driverId;

  static const String _widgetId = '356b646b3451333332303237';
  static const String _authToken = '476387T5hAUVO1QqE6912d88eP1';

  bool get isLoading => _isLoading;
  String? get error => _error;
  bool get isLoggedIn => _isLoggedIn;
  String? get phone => _phone;
  String? get userType => _userType;
  String? get accessToken => _accessToken;

  static final AuthService _instance = AuthService._internal();
  factory AuthService() => _instance;

  AuthService._internal() {
    _initialize();
  }

  Future<void> _initialize() async {
    try {
      msg91.OTPWidget.initializeWidget(_widgetId, _authToken);
      if (kDebugMode) print('✅ MSG91 OTP Widget initialized');
    } catch (e) {
      if (kDebugMode) print('❌ OTPWidget init error: $e');
    }

    _isLoggedIn = (await secureStorage.read(key: 'is_logged_in')) == 'true';
    _phone = await secureStorage.read(key: StorageKeys.phone);
    _userType = await secureStorage.read(key: StorageKeys.userType);
    _accessToken = await secureStorage.read(key: 'access_token');

    notifyListeners();
  }

  // ── Phone Normalization ───────────────────────────────────────────────────
  // For MSG91 SDK: returns "91XXXXXXXXXX" (12 digits with country code)
  static String _normalizeForMsg91(String raw) {
    final digits = raw.replaceAll(RegExp(r'[^0-9]'), '');
    if (digits.length == 12 && digits.startsWith('91')) return digits;
    if (digits.length == 10) return '91$digits';
    return digits;
  }

  // For Backend API: returns raw 10-digit number (strips +91 / 91 prefix)
  static String _normalizeForBackend(String raw) {
    final digits = raw.replaceAll(RegExp(r'[^0-9]'), '');
    if (digits.length == 12 && digits.startsWith('91')) {
      return digits.substring(2); // strip 91 → 10 digits
    }
    if (digits.length == 10) return digits;
    return digits;
  }

  Future<void> _clearAuthData() async {
    await secureStorage.delete(key: StorageKeys.phone);
    await secureStorage.delete(key: 'otp_req_id');
    await secureStorage.delete(key: StorageKeys.userType);
    await secureStorage.delete(key: 'access_token');
    await secureStorage.write(key: 'is_logged_in', value: 'false');

    try {
      await SharedPrefs.remove(StorageKeys.userType);
    } catch (e) {
      if (kDebugMode) print('⚠️ Error clearing SharedPrefs: $e');
    }

    _phone = null;
    _reqId = null;
    _userType = null;
    _accessToken = null;
    _isLoggedIn = false;
  }

  Future<void> _clearOtpSession() async {
    await secureStorage.delete(key: 'otp_req_id');
    _reqId = null;
    notifyListeners();
  }

  // ── Login with Username/Password ──────────────────────────────────────────
  Future<Map<String, dynamic>> loginWithPassword(
      String username, String password) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final uri = Uri.parse('$baseUrl/login/customer/login');
      final response = await http.post(
        uri,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'username': username, 'password': password}),
      );

      if (response.statusCode >= 200 && response.statusCode < 300) {
        final data = jsonDecode(response.body);

        _accessToken = data['token']?.toString();
        _phone = data['ph_no']?.toString();
        _userType = data['type']?.toString();
        _role = data['role']?.toString();
        _username = data['username']?.toString();
        _driverId = data['id']?.toString();

        if (_accessToken != null) {
          await secureStorage.write(key: 'access_token', value: _accessToken!);
          await secureStorage.write(key: 'is_logged_in', value: 'true');

          if (_phone != null) {
            await secureStorage.write(key: StorageKeys.phone, value: _phone!);
            await SharedPrefs.setString(StorageKeys.phone, _phone!);
          }
          if (_userType != null) {
            await secureStorage.write(
                key: StorageKeys.userType, value: _userType!);
            await SharedPrefs.setString(StorageKeys.userType, _userType!);
          }
          if (_driverId != null) {
            await SharedPrefs.setString(StorageKeys.driverId, _driverId!);
          }

          _isLoggedIn = true;
        }

        _isLoading = false;
        notifyListeners();
        return data;
      } else {
        final errBody = jsonDecode(response.body);
        _error = errBody['message']?.toString() ?? 'Login failed';
        _isLoading = false;
        notifyListeners();
        throw Exception(_error);
      }
    } catch (e) {
      _isLoading = false;
      _error = e.toString();
      notifyListeners();
      rethrow;
    }
  }

  // ── Send OTP ──────────────────────────────────────────────────────────────
  Future<bool> login(String rawPhone) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      await _clearOtpSession();

      // ✅ FIX: Use correct format for each target
      final msg91Phone = _normalizeForMsg91(rawPhone); // 91XXXXXXXXXX
      final backendPhone = _normalizeForBackend(rawPhone); // XXXXXXXXXX

      // 1. Check with backend using 10-digit phone
      try {
        final uri = Uri.parse('$baseUrl/login/customer/send-otp');
        final response = await http.post(
          uri,
          headers: {
            'Content-Type': 'application/json',
            'x-platform': 'mobile',
          },
          body: jsonEncode({'ph_no': backendPhone}), // ✅ 10-digit to backend
        );

        if (response.statusCode == 200) {
          final data = jsonDecode(response.body);
          _userType = data['type']?.toString();
          if (kDebugMode) print('📋 Backend user type: $_userType');
        } else {
          _userType = 'new';
        }
      } catch (e) {
        if (kDebugMode) print('⚠️ Backend send-otp check failed: $e');
        _userType = 'new';
      }

      // Persist resolved userType immediately
      await secureStorage.write(
          key: StorageKeys.userType, value: _userType ?? 'new');

      // 2. Send OTP via MSG91 SDK using 91XXXXXXXXXX
      final sdkResponse = await msg91.OTPWidget.sendOTP({
        'identifier': msg91Phone, // ✅ 91XXXXXXXXXX to MSG91
      });

      if (sdkResponse == null) {
        _isLoading = false;
        _error = 'No response from MSG91. Please try again.';
        notifyListeners();
        return false;
      }

      final map =
          Map<String, dynamic>.from(sdkResponse.cast<String, dynamic>());

      if (map['type'] == 'error' || map['error'] != null) {
        _isLoading = false;
        _error = map['message']?.toString() ??
            map['error']?.toString() ??
            'Failed to send OTP';
        notifyListeners();
        return false;
      }

      String? reqId;
      if (map['type'] == 'success') {
        reqId = map['message']?.toString();
      } else {
        for (final field in ['reqId', 'requestId', 'request_id']) {
          if (map[field] != null && map[field].toString().isNotEmpty) {
            reqId = map[field].toString();
            break;
          }
        }
      }

      if (reqId == null || reqId.isEmpty) {
        _isLoading = false;
        _error = 'MSG91 configuration issue. ReqId missing.';
        notifyListeners();
        return false;
      }

      _reqId = reqId;
      _phone = backendPhone; // ✅ Always store 10-digit as canonical phone

      await secureStorage.write(key: StorageKeys.phone, value: _phone!);
      await secureStorage.write(key: 'otp_req_id', value: _reqId!);

      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _isLoading = false;
      _error = 'Network error: $e';
      notifyListeners();
      return false;
    }
  }

  // ── Verify OTP ────────────────────────────────────────────────────────────
// ── Verify OTP ────────────────────────────────────────────────────────────
  Future<bool> verifyOtp(String phone, String otp) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _reqId ??= await secureStorage.read(key: 'otp_req_id');

      if (_reqId == null || _reqId!.isEmpty) {
        _isLoading = false;
        _error = 'Session expired. Request OTP again.';
        notifyListeners();
        return false;
      }

      final backendPhone = _normalizeForBackend(phone);

      // 1. Verify with MSG91 SDK
      final sdkResponse = await msg91.OTPWidget.verifyOTP({
        'reqId': _reqId!,
        'otp': otp,
      });

      if (sdkResponse == null) {
        _isLoading = false;
        _error = 'Invalid MSG91 response.';
        notifyListeners();
        return false;
      }

      final map =
          Map<String, dynamic>.from(sdkResponse.cast<String, dynamic>());

      final sdkSuccess = map['type'] == 'success' ||
          (map['message']?.toString().toLowerCase().contains('success') ??
              false);

      if (!sdkSuccess) {
        _isLoading = false;
        _error = map['message']?.toString() ?? 'Invalid OTP.';
        notifyListeners();
        return false;
      }

      await _clearOtpSession();

      _phone = backendPhone;
      await secureStorage.write(key: StorageKeys.phone, value: _phone!);
      await SharedPrefs.setString(StorageKeys.phone, _phone!);

      // ✅ FIX: Re-read from storage — covers singleton restart edge cases
      _userType ??= await secureStorage.read(key: StorageKeys.userType);
      if (kDebugMode)
        print('🔍 verifyOtp userType before backend call: $_userType');

      // ✅ FIX: Snapshot the userType from send-otp BEFORE calling backend
      // Backend verify-otp may return type:'new' if user lookup fails again
      // We trust the send-otp result as the source of truth for routing
      final routingUserType = _userType;

      // ✅ Skip backend call entirely for new users
      if (routingUserType == 'new') {
        _isLoading = false;
        notifyListeners();
        return true;
      }

      // 2. Call backend Verify OTP — only for existing users
      final uri = Uri.parse('$baseUrl/login/customer/verify-otp');
      final backendResponse = await http.post(
        uri,
        headers: {
          'Content-Type': 'application/json',
          'x-platform': 'mobile',
        },
        body: jsonEncode({
          'ph_no': backendPhone, // ✅ 10-digit
          'otp': otp,
        }),
      );

      if (backendResponse.statusCode == 200) {
        final data = jsonDecode(backendResponse.body);

        _accessToken = data['token']?.toString();
        final driverId = data['id']?.toString();
        final backendType = data['type']?.toString();

        if (_accessToken != null) {
          await secureStorage.write(key: 'access_token', value: _accessToken!);
        }
        if (driverId != null) {
          await SharedPrefs.setString(StorageKeys.driverId, driverId);
        }

        // ✅ FIX: Only update _userType if backend confirms 'user'
        // Never let backend 'new' overwrite a known 'user' from send-otp
        if (backendType == 'user') {
          _userType = 'user';
          await secureStorage.write(key: StorageKeys.userType, value: 'user');
          await SharedPrefs.setString(StorageKeys.userType, 'user');
        } else {
          // Keep the routingUserType (from send-otp) — don't downgrade
          _userType = routingUserType;
          if (kDebugMode)
            print(
                '⚠️ Backend returned type:$backendType but send-otp said:$routingUserType — keeping send-otp result');
        }

        await secureStorage.write(key: 'is_logged_in', value: 'true');
        _isLoggedIn = true;

        _isLoading = false;
        notifyListeners();
        return true;
      } else {
        _isLoading = false;
        try {
          final errData = jsonDecode(backendResponse.body);
          _error = errData['message']?.toString() ??
              'Backend verification failed: ${backendResponse.statusCode}';
        } catch (_) {
          _error =
              'Backend validation failed: HTTP ${backendResponse.statusCode}';
        }
        notifyListeners();
        return false;
      }
    } catch (e) {
      _isLoading = false;
      _error = e.toString();
      notifyListeners();
      return false;
    }
  }

  // ── Retry OTP ─────────────────────────────────────────────────────────────
  Future<bool> retryOtp({int? retryChannel}) async {
    try {
      _reqId ??= await secureStorage.read(key: 'otp_req_id');

      if (_reqId == null || _reqId!.isEmpty) {
        if (_phone != null && _phone!.isNotEmpty) {
          return await login(_phone!);
        }
        _error = 'Session expired. Request OTP again.';
        notifyListeners();
        return false;
      }

      final Map<String, dynamic> body = {'reqId': _reqId!};
      if (retryChannel != null) body['retryChannel'] = retryChannel;

      await msg91.OTPWidget.retryOTP(body);
      return true;
    } catch (e) {
      if (_phone != null && _phone!.isNotEmpty) {
        return await login(_phone!);
      }
      return false;
    }
  }

  Future<void> logout() async {
    await _clearAuthData();
    notifyListeners();
  }

  // ── Reset Password ─────────────────────────────────────────────────────────
  Future<void> resetPassword(String phoneNumber, String newPassword) async {
    // ✅ FIX: Always send 10-digit phone to backend
    final backendPhone = _normalizeForBackend(phoneNumber);

    final uri = Uri.parse('$baseUrl/login/customer/forgot-password');
    final response = await http.post(
      uri,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'ph_no': backendPhone, // ✅ 10-digit
        'password': newPassword,
      }),
    );

    if (response.statusCode < 200 || response.statusCode >= 300) {
      final error = jsonDecode(response.body);
      throw Exception(error['message'] ?? 'Failed to reset password');
    }
  }
}
