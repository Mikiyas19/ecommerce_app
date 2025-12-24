import 'dart:convert';
import 'package:ecommerce_app/core/error/exception.dart';
import 'package:ecommerce_app/features/product/data/datasources/product_remote_data_source_impl.dart';
import 'package:ecommerce_app/features/product/data/models/product_model.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:http/http.dart' as http;

@GenerateMocks([http.Client])
import 'product_remote_data_source_impl_test.mocks.dart';

void main() {
  late ProductRemoteDataSourceImpl dataSource;
  late MockClient mockHttpClient;

  setUp(() {
    mockHttpClient = MockClient();
    dataSource = ProductRemoteDataSourceImpl(client: mockHttpClient);
  });

  group('getProducts', () {
    final tProductModelList = [
      const ProductModel(id: '1', name: 'T', description: 'D', price: 1.0, imageUrl: 'i')
    ];

    test('should return list of products when response is 200', () async {
      when(mockHttpClient.get(any, headers: anyNamed('headers'))).thenAnswer(
            (_) async => http.Response(
            json.encode({'data': tProductModelList.map((e) => e.toJson()).toList()}), 200),
      );

      final result = await dataSource.getProducts();

      expect(result, equals(tProductModelList));
    });
  });

  group('getProduct', () {
    const tId = '1';
    const tProductModel = ProductModel(id: '1', name: 'T', description: 'D', price: 1.0, imageUrl: 'i');

    test('should return product when response is 200', () async {
      when(mockHttpClient.get(any, headers: anyNamed('headers'))).thenAnswer(
            (_) async => http.Response(json.encode({'data': tProductModel.toJson()}), 200),
      );

      final result = await dataSource.getProduct(tId);

      expect(result, equals(tProductModel));
    });

    test('should throw ServerException when response is 404', () async {
      when(mockHttpClient.get(any, headers: anyNamed('headers'))).thenAnswer(
            (_) async => http.Response('Not Found', 404),
      );

      final call = dataSource.getProduct;

      expect(() => call(tId), throwsA(isA<ServerException>()));
    });
  });
}