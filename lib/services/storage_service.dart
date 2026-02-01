import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/product_model.dart';
import '../models/sale_model.dart';

class StorageService {
  static SharedPreferences? _prefs;

  static Future init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  // 🔐 AUTH
  static bool isLoggedIn() {
    return _prefs?.getBool('isLoggedIn') ?? false;
  }

  static void setLogin(bool value) {
    _prefs?.setBool('isLoggedIn', value);
  }

  // 📦 PRODUCTS
  static void saveProducts(List<ProductModel> products) {
    List<String> list = products.map((e) => jsonEncode(e.toJson())).toList();
    _prefs?.setStringList('products', list);
  }

  static List<ProductModel> getProducts() {
    List<String> list = _prefs?.getStringList('products') ?? [];
    return list.map((e) => ProductModel.fromJson(jsonDecode(e))).toList();
  }

  // 🛒 SALES
  static void saveSales(List<SaleModel> sales) {
    List<String> list = sales.map((e) => jsonEncode(e.toJson())).toList();
    _prefs?.setStringList('sales', list);
  }

  static List<SaleModel> getSales() {
    List<String> list = _prefs?.getStringList('sales') ?? [];
    return list.map((e) => SaleModel.fromJson(jsonDecode(e))).toList();
  }

  // 🧹 CLEAR
  static void clearAll() {
    _prefs?.clear();
  }
}
