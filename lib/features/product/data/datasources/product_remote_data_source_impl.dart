import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../../../core/constants/api_constants.dart';
import '../../../../core/error/exception.dart';
import '../models/product_model.dart';
import 'product_remote_data_source.dart';

class ProductRemoteDataSourceImpl implements ProductRemoteDataSource {
  final http.Client client;

  ProductRemoteDataSourceImpl({required this.client});

  /// Reusable helper to handle common response logic
  dynamic _handleResponse(http.Response response, int successCode) {
    if (response.statusCode == successCode) {
      return json.decode(response.body)['data'];
    } else {
      throw ServerException();
    }
  }

  @override
  Future<List<ProductModel>> getProducts() async {
    final response = await client.get(
      Uri.parse(ApiConstants.baseUrl),
      headers: ApiConstants.headers,
    );
    final List data = _handleResponse(response, 200);
    return data.map((product) => ProductModel.fromJson(product)).toList();
  }

  @override
  Future<ProductModel> getProduct(String id) async {
    final response = await client.get(
      Uri.parse('${ApiConstants.baseUrl}/$id'),
      headers: ApiConstants.headers,
    );
    final data = _handleResponse(response, 200);
    return ProductModel.fromJson(data);
  }

  @override
  Future<void> insertProduct(ProductModel product) async {
    final response = await client.post(
      Uri.parse(ApiConstants.baseUrl),
      body: json.encode(product.toJson()),
      headers: ApiConstants.headers,
    );
    _handleResponse(response, 201);
  }

  @override
  Future<void> updateProduct(ProductModel product) async {
    final response = await client.patch(
      Uri.parse('${ApiConstants.baseUrl}/${product.id}'),
      body: json.encode(product.toJson()),
      headers: ApiConstants.headers,
    );
    _handleResponse(response, 200);
  }

  @override
  Future<void> deleteProduct(String id) async {
    final response = await client.delete(
      Uri.parse('${ApiConstants.baseUrl}/$id'),
      headers: ApiConstants.headers,
    );
    _handleResponse(response, 200);
  }
}