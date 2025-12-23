import 'dart:convert';
import 'package:ecommerce_app/core/error/exception.dart';
import 'package:ecommerce_app/features/product/data/datasources/product_local_data_source_impl.dart';
import 'package:ecommerce_app/features/product/data/models/product_model.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:shared_preferences/shared_preferences.dart';

@GenerateMocks([SharedPreferences])
import 'product_local_data_source_impl_test.mocks.dart';

void main() {
  late ProductLocalDataSourceImpl dataSource;
  late MockSharedPreferences mockSharedPreferences;

  setUp(() {
    mockSharedPreferences = MockSharedPreferences();
    dataSource = ProductLocalDataSourceImpl(sharedPreferences: mockSharedPreferences);
  });

  final tProductModelList = [
    const ProductModel(id: '1', name: 'Test', description: 'Desc', price: 10.0, imageUrl: 'url')
  ];

  group('getLastProducts', () {
    test('should return ProductModel list from SharedPreferences when there is data in cache', () async {
      when(mockSharedPreferences.getString(any)).thenReturn(json.encode(tProductModelList.map((p) => p.toJson()).toList()));

      final result = await dataSource.getLastProducts();

      verify(mockSharedPreferences.getString('CACHED_PRODUCTS'));
      expect(result, equals(tProductModelList));
    });

    test('should throw a CacheException when there is no cached value', () async {
      when(mockSharedPreferences.getString(any)).thenReturn(null);

      final call = dataSource.getLastProducts;

      expect(() => call(), throwsA(isA<CacheException>()));
    });
  });

  group('cacheProducts', () {
    test('should call SharedPreferences to store the data', () async {
      when(mockSharedPreferences.setString(any, any)).thenAnswer((_) async => true);

      await dataSource.cacheProducts(tProductModelList);

      final expectedJsonString = json.encode(tProductModelList.map((p) => p.toJson()).toList());
      verify(mockSharedPreferences.setString('CACHED_PRODUCTS', expectedJsonString));
    });
  });
}