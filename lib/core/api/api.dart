class Api {
  Api._();

  /// URL
  static const String baseUrl = "https://fastapi-books-app.onrender.com";

  /// ENDPOINTS
  // auth
  static const String signUp = "$baseUrl/auth/signup";
  static const String verify = "$baseUrl/auth/verify";
  static const String logIn = "$baseUrl/auth/login";
  static const String forgotPassword = "$baseUrl/auth/forgot-password";
  static const String verifyPasswordResetOtp =
      "$baseUrl/auth/verify-password-reset-otp";
  static const String resetPassword = "$baseUrl/auth/reset-password";

  // books
  static const String search = "$baseUrl/search";
  static const String specialOffers = "$baseUrl/books/offers";
  static const String topOfWeek = "$baseUrl/top-of-week/";

  // vendors
  static const String vendors = "$baseUrl/vendors";
  static const String vendorCategories = "$baseUrl/vendor-categories";

  // authors
  static const String authors = "$baseUrl/authors";


  // categories
  static const String categoryBooks = "$baseUrl/categories";


  // HEADERS
  static const Map<String, String> getHeaders = {
    'Content-Type': 'application/json',
  };
  static const Map<String, String> postHeaders = {
    'Content-Type': 'application/json',
    'Accept': 'application/json',
  };
}
