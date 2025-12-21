import '../models/product_model.dart';

abstract class ProductRemoteDataSource {
  /// Calls the remote API to fetch all products.
  Future<List<ProductModel>> getProducts();

  /// Calls the remote API to fetch a specific product by ID.
  Future<ProductModel> getProduct(String id);

  /// Sends a new product model to the server.
  Future<void> insertProduct(ProductModel product);

  /// Updates an existing product on the server.
  Future<void> updateProduct(ProductModel product);

  /// Deletes a product from the server.
  Future<void> deleteProduct(String id);
}