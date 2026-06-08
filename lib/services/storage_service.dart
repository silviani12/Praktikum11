import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
// Pastikan import ini sesuai dengan letak ProductModel kamu
import '../models/product_model.dart';

class StorageService {
  static const String _storageKey = 'products_local_storage';

  // [CREATE, UPDATE, DELETE] - Menyimpan ulang list produk ke shared_preferences
  static Future<void> saveProducts(List<ProductModel> products) async {
    final prefs = await SharedPreferences.getInstance();
    // Menggunakan method toJson() bawaan dari modelmu
    List<String> jsonList = products.map((product) => product.toJson()).toList();
    await prefs.setStringList(_storageKey, jsonList);
  }

  // [READ] - Mengambil semua produk dari local storage
  static Future<List<ProductModel>> getProducts() async {
    final prefs = await SharedPreferences.getInstance();
    List<String>? jsonList = prefs.getStringList(_storageKey);
    
    if (jsonList == null) return [];
    
    // Menggunakan factory fromJson() bawaan dari modelmu
    return jsonList.map((item) => ProductModel.fromJson(item)).toList();
  }
}