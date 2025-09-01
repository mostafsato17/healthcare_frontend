class applinks {
  // static const String baseUrl = "http://192.168.1.8:8000/api";
  static const String baseUrl = "http://10.0.2.2:8000/api";
  // static const String baseUrl = "http://192.168.56.1:8000/api";
  // static const String baseUrl = "http://localhost:8000/api";
  // static const String baseUrl = "http://127.0.0.1:8000/api";

  // photo link

  static const String baseImageUrl = "http://10.0.2.2:8000/storage/";

  // User routes
  static const String userLogin = '$baseUrl/user/login';
  static const String userRegister = '$baseUrl/user/register';
  static const String getAllUsers = '$baseUrl/user/getUsers';
  static const String getUserDetails = '$baseUrl/user/getUserDeatils';
  static const String updateUserData = '$baseUrl/user/update';
  static const String updateUserName = '$baseUrl/user/changeName';

  // Doctor routes
  static const String addDoctor = '$baseUrl/doctor/addDoctor';
  static const String getAllDoctors = '$baseUrl/doctor/getDoctor';
  static const String getDoctorDetails = '$baseUrl/doctor/getDoctorDeatils';

  // Article routes
  static const String addArticle = '$baseUrl/article/addArticle';
  // static const String getAllArticles = '$baseUrl/article/getArticle';
  static const String getAllArticles = '$baseUrl/article/getArticle';
  static const String showArticlesFavorites =
      '$baseUrl/article/favoriteArticles';

  // Favorite routes
  static const String addFavorite = '$baseUrl/favorite/addFavorite';
  static const String removeFavorite = '$baseUrl/favorite/removeFavorite';
  static const String favoriteProductAddOrRmv =
      '$baseUrl/favorite/favoriteProduct';
  // static const String removeProductFavorite =
  // '$baseUrl/favorite/removeFavoriteProduct';
  static const String getFavorites = '$baseUrl/favorite/getFavorite';
  static const String checkFavorite = '$baseUrl/favorite/checkFavorite';

  // Cart routes
  static const String addCart = '$baseUrl/cart/addCart';
  static const String productQuantity = '$baseUrl/cart/productQuantity';
  static const String removeCart = '$baseUrl/cart/removeCart';
  static const String getCart = '$baseUrl/cart/getCart';
  static const String checkoutCart = '$baseUrl/cart/checkoutCart';
  static const String garbageIcon = '$baseUrl/cart/garbageIcon';
 
  // search routes

  static const String searching = '$baseUrl/search/search';
  static const String productSearch = '$baseUrl/search/productsSearch';

  // pharmacy routes

  // static const String addProduct = '$baseUrl/product/addProduct';
  static const String getAllProducts = '$baseUrl/product/getAllProducts';
  static const String getSaleProducts = '$baseUrl/product/getSaleProducts';
  static const String getOnSaleProducts = '$baseUrl/product/getOnSaleProducts';
  static const String favoriteProduct = '$baseUrl/product/favoriteProduct';

  // static const String addCoupon = '$baseUrl/coupon/addCoupon';
  static const String getCoupon = '$baseUrl/coupon/getCoupon';
  static const String findCoupon = '$baseUrl/coupon/findCoupon';

  // Appointment routes

  static const String addAppointment = '$baseUrl/appointments/bookAppointment';
  static const String showAppointment =
      '$baseUrl/appointments/getDoctorAppointments';
  static const String showNotificationAppointment =
      '$baseUrl/appointments/getNotification';

  /// not works =================================
  // static const String test3 =
  //     "http://10.0.2.2:8000/api/fetachTest";

  // static const String test5 =
  //     "http://192.168.1.8:8000/api/fetachTest";
  // static const String test6 =
  // "http://192.168.56.1:8000/api/fetachTest";
}
