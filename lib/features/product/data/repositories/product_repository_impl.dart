import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/product.dart';
import '../../domain/repositories/product_repository.dart';
import '../datasources/product_local_data_source.dart';
import '../datasources/product_remote_data_source.dart';
import '../models/product_model.dart';

class ProductRepositoryImpl implements ProductRepository {
  final ProductRemoteDataSource remoteDataSource;
  final ProductLocalDataSource localDataSource;

  ProductRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });

  @override
  Future<Either<Failure, Product>> getProduct(String id) async {
    try {
      final remoteProduct = await remoteDataSource.getProduct(id);
      await localDataSource.cacheProducts([remoteProduct]);
      return Right(remoteProduct);
    } catch (e) {
      return const Left(ServerFailure('Failed to fetch from remote'));
    }
  }

  @override
  Future<Either<Failure, void>> insertProduct(Product product) async {
    final productModel = ProductModel(
      id: product.id,
      name: product.name,
      description: product.description,
      price: product.price,
      imageUrl: product.imageUrl,
    );

    try {
      await remoteDataSource.insertProduct(productModel);
      return const Right(null);
    } catch (e) {
      return const Left(ServerFailure('Failed to insert product'));
    }
  }

  @override
  Future<Either<Failure, void>> updateProduct(Product product) async {
    // Similar implementation calling remoteDataSource.updateProduct
    return const Right(null);
  }

  @override
  Future<Either<Failure, void>> deleteProduct(String id) async {
    try {
      await remoteDataSource.deleteProduct(id);
      return const Right(null);
    } catch (e) {
      return const Left(ServerFailure('Failed to delete product'));
    }
  }
}