class UrlStore {
  static String baseUrl = 'http://127.0.0.200:8080';

  static String login = '/api/auth/login';
  static String registration = '/api/auth/registration';
  static String logout = '/api/auth/logout';

  static String user = '/api/users/';
  static String userAvatar = '/api/users/avatar';
  static String reviews = '/api/reviews';
  static String review(int reviewId) => '$reviews/$reviewId';
  static String reviewsByUser = '$reviews/user';
  static String reviewsByBook = '$reviews/by-book';
  static String reviewByBookAndUser = '$reviews/by-book-user';
  static String books = '/api/books';

  static String cart = '/api/cart';
  static String order = '/api/order/';
}
