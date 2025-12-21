import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/network/network_info.dart';
import '../../domain/entities/product.dart';
import '../../domain/repositories/product_repository.dart';
import '../datasources/product_local_data_source.dart';
import '../datasources/product_remote_data_source.dart';
import '../models/product_model.dart';

class ProductRepositoryImpl implements ProductRepository {
  final ProductRemoteDataSource remoteDataSource;
  final ProductLocalDataSource localDataSource;
  final NetworkInfo networkInfo;

  ProductRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
    required this.networkInfo,
  });

  @override
  Future<Either<Failure, Product>> getProduct(String id) async {
    if (await networkInfo.isConnected) {
      try {
        final remoteProduct = await remoteDataSource.getProduct(id);
        await localDataSource.cacheProducts([remoteProduct]);
        return Right(remoteProduct);
      } catch (e) {
        return const Left(ServerFailure('Server Error'));
      }
    } else {
      try {
        final localProducts = await localDataSource.getLastProducts();
        return Right(localProducts.first);
      } catch (e) {
        return const Left(CacheFailure('No cached data found'));
      }
    }
  }

  @override
  Future<Either<Failure, void>> insertProduct(Product product) async {
    if (await networkInfo.isConnected) {
      try {
        final productModel = ProductModel(
          id: product.id,
          name: product.name,
          description: product.description,
          price: product.price,
          imageUrl: product.imageUrl,
        );
        await remoteDataSource.insertProduct(productModel);
        return const Right(null);
      } catch (e) {
        return const Left(ServerFailure('Insert Failed'));
      }
    } else {
      return const Left(ConnectionFailure('No Network Connection'));
    }
  }

  @override
  Future<Either<Failure, void>> updateProduct(Product product) async {
    if (await networkInfo.isConnected) {
      try {
        final productModel = ProductModel(
          id: product.id,
          name: product.name,
          description: product.description,
          price: product.price,
          imageUrl: product.imageUrl,
        );
        await remoteDataSource.updateProduct(productModel);
        return const Right(null);
      } catch (e) {
        return const Left(ServerFailure('Update Failed'));
      }
    } else {
      return const Left(ConnectionFailure('No Network Connection'));
    }
  }

  @override
  Future<Either<Failure, void>> deleteProduct(String id) async {
    if (await networkInfo.isConnected) {
      try {
        await remoteDataSource.deleteProduct(id);
        return const Right(null);
      } catch (e) {
        return const Left(ServerFailure('Delete Failed'));
      }
    } else {
      return const Left(ConnectionFailure('No Network Connection'));
    }
  }
}