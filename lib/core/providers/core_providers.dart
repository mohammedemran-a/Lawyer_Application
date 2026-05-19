import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../api/api_client.dart';

/// Provider رئيسي للـ ApiClient — يُستخدم في كل feature
final apiClientProvider = Provider<ApiClient>((ref) {
  return ApiClient();
});
