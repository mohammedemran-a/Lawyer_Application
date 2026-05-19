/// يمكن توسيعه لاحقاً بـ connectivity_plus للتحقق من الاتصال
abstract class NetworkInfo {
  Future<bool> get isConnected;
}
