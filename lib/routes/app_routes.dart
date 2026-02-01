import 'package:get/get.dart';
import '../views/auth/splash_view.dart';
import '../views/auth/login_view.dart';
import '../views/auth/register_view.dart';
import '../views/dashboard/dashboard_view.dart';
import '../views/product/add_product_view.dart';
import '../views/sales/sales_view.dart';
import '../views/settings/settings_view.dart';
import '../views/product/product_list_view.dart';

class AppRoutes {
  static const splash = '/splash';
  static const login = '/login';
  static const register = '/register';
  static const home = '/home';
  static const addProduct = '/add-product';
  static const sales = '/sales';
  static const settings = '/settings';
  static const productList = '/products';

  static final routes = [
    GetPage(name: splash, page: () => SplashView()),
    GetPage(name: login, page: () => LoginView()),
    GetPage(name: register, page: () => RegisterView()),
    GetPage(name: home, page: () => DashboardView()),
    GetPage(name: addProduct, page: () => AddProductView()),
    GetPage(name: sales, page: () => SalesView()),
    GetPage(name: settings, page: () => SettingsView()),
    GetPage(name: productList, page: () => ProductListView()),
  ];
}
