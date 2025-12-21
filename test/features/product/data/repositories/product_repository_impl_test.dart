import 'package:dartz/dartz.dart';
import 'package:ecommerce_app/core/error/failures.dart';
import 'package:ecommerce_app/features/product/data/datasources/product_local_data_source.dart';
import 'package:ecommerce_app/features/product/data/datasources/product_remote_data_source.dart';
import 'package:ecommerce_app/features/product/data/models/product_model.dart';
import 'package:ecommerce_app/features/product/data/repositories/product_repository_impl.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

// Generate Mocks for the contracts defined in Task 11
@GenerateMocks([ProductRemoteDataSource, ProductLocalDataSource])
import 'product_repository_impl_test.mocks.dart';

void main() {
  late ProductRepositoryImpl repository;
  late MockProductRemoteDataSource mockRemoteDataSource;
  late MockProductLocalDataSource mockLocalDataSource;

  setUp(() {
    mockRemoteDataSource = MockProductRemoteDataSource();
    mockLocalDataSource = MockProductLocalDataSource();
    repository = ProductRepositoryImpl(
      remoteDataSource: mockRemoteDataSource,
      localDataSource: mockLocalDataSource,
    );
  });

  const tProductModel = ProductModel(
    id: '1',
    name: 'Test Product',
    description: 'Test Description',
    price: 100.0,
    imageUrl: 'test.png',
  );

  group('getProduct', () {
    test(
      'should return remote data when the call to remote data source is successful',
          () async {
        // arrange
        when(mockRemoteDataSource.getProduct(any))
            .thenAnswer((_) async => tProductModel);

        // act
        final result = await repository.getProduct('1');

        // assert
        verify(mockRemoteDataSource.getProduct('1'));
        expect(result, equals(const Right(tProductModel)));
      },
    );

    test(
      'should cache the data locally when the call to remote data source is successful',
          () async {
        // arrange
        when(mockRemoteDataSource.getProduct(any))
            .thenAnswer((_) async => tProductModel);

        // act
        await repository.getProduct('1');

        // assert
        verify(mockRemoteDataSource.getProduct('1'));
        verify(mockLocalDataSource.cacheProducts([tProductModel]));
      },
    );

    test(
      'should return server failure when the call to remote data source is unsuccessful',
          () async {
        // arrange
        when(mockRemoteDataSource.getProduct(any))
            .thenThrow(Exception());

        // act
        final result = await repository.getProduct('1');

        // assert
        verify(mockRemoteDataSource.getProduct('1'));
        expect(result, equals(const Left(ServerFailure('Failed to fetch from remote'))));
      },
    );
  });
}