import '../models/product_model.dart';

abstract class ProductLocalDataSource {
  /// Gets the cached list of [ProductModel] which was stored locally.
  Future<List<ProductModel>> getLastProducts();

  /// Caches a list of products to the local storage.
  Future<void> cacheProducts(List<ProductModel> productsToCache);
}