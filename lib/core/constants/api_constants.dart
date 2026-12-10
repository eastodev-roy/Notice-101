/// Mock API endpoint definitions for Notice 101.
class ApiConstants {
  ApiConstants._();

  static const String baseUrl = 'https://mock.notice101.local';

  static const String notices = '/notices';
  static String markNoticeRead(String id) => '/notices/$id/read';
  static String markNoticeUnread(String id) => '/notices/$id/unread';
  static const String markAllNoticesRead = '/notices/read-all';

  static Map<String, String> get defaultHeaders => const {
    'Content-Type': 'application/json; charset=UTF-8',
    'Accept': 'application/json',
  };
}
