import 'dart:convert';
import 'package:demo_app/product_model.dart';
import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:http/http.dart' as http;

class ApiClass {
  final Box Productsbox = Hive.box('Products_data');

  Future<product?> fetchproducts() async {
    final String apiurl = 'https://dummyjson.com/products';
    try {
      final response = await http.get(Uri.parse(apiurl));

      debugPrint('rsespspspspspspsp $response');
      if (response.statusCode == 200 || response.statusCode == 201) {
        final responsebody = jsonDecode(response.body);
        final data = product.fromJson(responsebody);
        Productsbox.put('products', jsonEncode(responsebody));
        debugPrint('data received $data');
        return data;
      } else {
        return null;
      }
    } catch (e) {
      debugPrint('Eror $e');
      final cachedproducts = Productsbox.get('products');
      if (cachedproducts != null) {
        try {
          final cacheddata = jsonDecode(cachedproducts);
          return product.fromJson(cacheddata);
        } catch (e) {
          return null;
        }
      }
    }
  }
}
