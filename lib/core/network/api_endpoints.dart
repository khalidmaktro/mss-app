/// Relative API paths. The base URL comes from `.env` (`BASE_URL`).
abstract final class ApiEndpoints {
  static const String posts = '/posts';
  static String post(int id) => '/posts/$id';
}
