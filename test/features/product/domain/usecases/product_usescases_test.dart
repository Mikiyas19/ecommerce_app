import 'package:dartz/dartz.dart';
import 'package:ecommerce_app/features/product/domain/entities/product.dart';
import 'package:ecommerce_app/features/product/domain/repositories/product_repository.dart';
import 'package:ecommerce_app/features/product/domain/usecases/get_product.dart';
import 'package:ecommerce_app/features/product/domain/usecases/insert_product.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

// Generates the mock class
import 'product_usescases_test.mocks.dart';

@GenerateMocks([ProductRepository])
void main() {
  late MockProductRepository mockRepository;
  late GetProduct getProductUsecase;
  late InsertProduct insertProductUsecase;

  setUp(() {
    mockRepository = MockProductRepository();
    getProductUsecase = GetProduct(mockRepository);
    insertProductUsecase = InsertProduct(mockRepository);
  });

  const tProduct = Product(
    id: '1',
    name: 'Test Product',
    description: 'A test description',
    price: 99.99,
    imageUrl: 'https://image.com/test.png',
  );

  test('should get product from the repository', () async {
    // Arrange
    when(mockRepository.getProduct('1'))
        .thenAnswer((_) async => const Right(tProduct));
    // Act
    final result = await getProductUsecase.execute('1');
    // Assert
    expect(result, const Right(tProduct));
    verify(mockRepository.getProduct('1'));
  });

  test('should insert product to the repository', () async {
    // Arrange
    when(mockRepository.insertProduct(tProduct))
        .thenAnswer((_) async => const Right(null));
    // Act
    final result = await insertProductUsecase.execute(tProduct);
    // Assert
    expect(result, const Right(null));
    verify(mockRepository.insertProduct(tProduct));
  });
}