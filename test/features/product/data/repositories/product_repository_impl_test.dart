import 'package:dartz/dartz.dart';
import 'package:ecommerce_app/core/error/failures.dart';
import 'package:ecommerce_app/core/network/network_info.dart';
import 'package:ecommerce_app/features/product/data/datasources/product_local_data_source.dart';
import 'package:ecommerce_app/features/product/data/datasources/product_remote_data_source.dart';
import 'package:ecommerce_app/features/product/data/models/product_model.dart';
import 'package:ecommerce_app/features/product/data/repositories/product_repository_impl.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

// 1. Add NetworkInfo to the mock generation
@GenerateMocks([ProductRemoteDataSource, ProductLocalDataSource, NetworkInfo])
import 'product_repository_impl_test.mocks.dart';

void main() {
  late ProductRepositoryImpl repository;
  late MockProductRemoteDataSource mockRemoteDataSource;
  late MockProductLocalDataSource mockLocalDataSource;
  late MockNetworkInfo mockNetworkInfo;

  setUp(() {
    mockRemoteDataSource = MockProductRemoteDataSource();
    mockLocalDataSource = MockProductLocalDataSource();
    mockNetworkInfo = MockNetworkInfo();

    // 2. Inject the mockNetworkInfo into the repository
    repository = ProductRepositoryImpl(
      remoteDataSource: mockRemoteDataSource,
      localDataSource: mockLocalDataSource,
      networkInfo: mockNetworkInfo,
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
    test('should check if the device is online', () async {
      // arrange
      when(mockNetworkInfo.isConnected).thenAnswer((_) async => true);
      when(mockRemoteDataSource.getProduct(any)).thenAnswer((_) async => tProductModel);
      // act
      await repository.getProduct('1');
      // assert
      verify(mockNetworkInfo.isConnected);
    });

    group('device is online', () {
      setUp(() {
        when(mockNetworkInfo.isConnected).thenAnswer((_) async => true);
      });

      test('should return remote data when the call to remote data source is successful', () async {
        // arrange
        when(mockRemoteDataSource.getProduct(any)).thenAnswer((_) async => tProductModel);
        // act
        final result = await repository.getProduct('1');
        // assert
        expect(result, equals(const Right(tProductModel)));
      });

      test('should cache data locally when remote call is successful', () async {
        // arrange
        when(mockRemoteDataSource.getProduct(any)).thenAnswer((_) async => tProductModel);
        // act
        await repository.getProduct('1');
        // assert
        verify(mockLocalDataSource.cacheProducts([tProductModel]));
      });
    });

    group('device is offline', () {
      setUp(() {
        when(mockNetworkInfo.isConnected).thenAnswer((_) async => false);
      });

      test('should return last locally cached data when present', () async {
        // arrange
        when(mockLocalDataSource.getLastProducts()).thenAnswer((_) async => [tProductModel]);
        // act
        final result = await repository.getProduct('1');
        // assert
        verifyZeroInteractions(mockRemoteDataSource);
        verify(mockLocalDataSource.getLastProducts());
        expect(result, equals(const Right(tProductModel)));
      });

      test('should return CacheFailure when there is no cached data', () async {
        // arrange
        when(mockLocalDataSource.getLastProducts()).thenThrow(Exception());
        // act
        final result = await repository.getProduct('1');
        // assert
        expect(result, equals(const Left(CacheFailure('No cached data found'))));
      });
    });
  });
}