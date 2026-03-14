class Applink {
  // ======== SERVER ============
  static const String servername = "http://10.0.2.2/e-commerce_app";
  // "https://agc-company.info/test_k/e-commerce_app/";

  // ======== AUTH ============
  static const String auth = '$servername/auth';
  static const String signup = '$auth/signup.php';
  static const String verifycode = '$auth/verifycode.php';
  static const String login = '$auth/signin.php';
  static const String resendemail = '$auth/resendemail.php';

  // ======== FORGET PASSWORD ============
  static const String forgetpassword = '$servername/forgetpassword';
  static const String checkemail = '$forgetpassword/checkemail.php';
  static const String verifycodereset = '$forgetpassword/verifycode.php';
  static const String resetpasssword = '$forgetpassword/resetpassword.php';

  // ======== HOME ============
  static const String homepage = '$servername/home.php';
  static const String items = '$servername/items/view.php';
  static const String search = '$servername/items/search.php';
  static const String notifications = '$servername/notifications.php';
  static const String offers = '$servername/offers.php';
  static const String rating = '$servername/rating.php';

  // ======== IMAGE ============

  static const String upload = '$servername/upload';
  static const String imageCategories = '$upload/categories';
  static const String imageItems = '$upload/items';

  // ======== FAVOURITE ============
  static String favourite = '$servername/favourite';
  static String addfav = '$favourite/add.php';
  static String removefav = '$favourite/remove.php';
  static String viewfav = '$favourite/view.php';
  static String deletefromfavroite = '$favourite/deletefromfavroite.php';

  // ======== CART ============
  static String cart = '$servername/cart';
  static String addcart = '$cart/add.php';
  static String removecart = '$cart/delete.php';
  static String viewcart = '$cart/view.php';
  static String getcount = '$cart/getcount.php';

  // ======== Cuppon ============
  static String cuppon = '$servername/cuppon';
  static String checkcuppon = '$cuppon/checkcuppon.php';

  // ======== ORDERS ============
  static String orders = '$servername/orders';
  static String checkout = '$orders/checkout.php';
  static String pending = '$orders/pending.php';
  static String archive = '$orders/archive.php';
  static String orderdetails = '$orders/details.php';
  static String ordersdelete = '$orders/delete.php';
}
