class ApiEndpoints {
  static const String baseUrl = 'http://192.168.43.66:8000/api';

  // Auth
  static const String login = '/login';
  static const String logout = '/logout';
  static const String refresh = '/refresh';
  static const String me = '/me';
  static const String deviceToken = '/device-token';

  // Cases
  static const String cases = '/cases';
  static String caseById(int id) => '/cases/$id';

  // Hearings
  static const String hearings = '/hearings';
  static String hearingById(int id) => '/hearings/$id';

  // Tasks
  static const String tasks = '/tasks';
  static String taskById(int id) => '/tasks/$id';

  // Notifications
  static const String notifications = '/notifications';
  static const String newNotifications = '/notifications/new';
  static String markNotificationRead(String id) => '/notifications/$id/read';

  // Bot
  static const String bot = '/logal-assistant-bots';
  static String botById(int id) => '/logal-assistant-bots/$id';

  // Authorizations
  static const String authorizations = '/authorizations';
  static String authorizationById(int id) => '/authorizations/$id';

  // Documents
  static const String documents = '/documents';
  static String documentById(int id) => '/documents/$id';

  // Contracts
  static const String contracts = '/contracts';
  static String contractById(int id) => '/contracts/$id';

  // Consultations
  static const String consultations = '/consultations';
  static String consultationById(int id) => '/consultations/$id';

  // Laws
  static const String laws = '/laws';
  static String lawById(int id) => '/laws/$id';

  // Calendar
  static const String calendar = '/calendar';
}
