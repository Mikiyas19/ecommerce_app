import 'dart:convert';
import 'package:ecommerce_app/features/product/data/models/product_model.dart';
import 'package:ecommerce_app/features/product/domain/entities/product.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const tProductModel = ProductModel(
    id: '1',
    name: 'Test Product',
    description: 'Description',
    price: 99.99,
    imageUrl: 'image.png',
  );

  test('should be a subclass of Product entity', () async {
    expect(tProductModel, isA<Product>());
  });

  group('fromJson', () {
    test('should return a valid model from JSON', () async {
      final Map<String, dynamic> jsonMap = {
        "id": "1",
        "name": "Test Product",
        "description": "Description",
        "price": 99.99,
        "imageUrl": "image.png"
      };

      final result = ProductModel.fromJson(jsonMap);

      expect(result, tProductModel);
    });
  });

  group('toJson', () {
    test('should return a JSON map containing the proper data', () async {
      final result = tProductModel.toJson();

      final expectedMap = {
        "id": "1",
        "name": "Test Product",
        "description": "Description",
        "price": 99.99,
        "imageUrl": "image.png"
      };

      expect(result, expectedMap);
    });
  });
}