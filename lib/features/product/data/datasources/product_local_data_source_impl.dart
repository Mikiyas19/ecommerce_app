import 'package:shared_preferences/shared_preferences.dart';
import '../../../../core/error/exception.dart';
import '../../../../core/util/json_helper.dart'; // New Utility
import '../models/product_model.dart';
import 'product_local_data_source.dart';

const CACHED_PRODUCTS = 'CACHED_PRODUCTS';

class ProductLocalDataSourceImpl implements ProductLocalDataSource {
  final SharedPreferences sharedPreferences;

  ProductLocalDataSourceImpl({required this.sharedPreferences});

  @override
  Future<List<ProductModel>> getLastProducts() {
    final jsonString = sharedPreferences.getString(CACHED_PRODUCTS);
    if (jsonString != null) {
      return Future.value(JsonHelper.jsonToList(
          jsonString,
              (json) => ProductModel.fromJson(json)
      ));
    } else {
      throw CacheException();
    }
  }

  @override
  Future<void> cacheProducts(List<ProductModel> productsToCache) {
    final String jsonString = JsonHelper.listToJson(
        productsToCache,
            (product) => product.toJson()
    );
    return sharedPreferences.setString(CACHED_PRODUCTS, jsonString);
  }
}