import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/product.dart';
import '../../domain/repositories/product_repository.dart';
import '../models/product_model.dart';

class ProductRepositoryImpl implements ProductRepository {
  // In a real app, you would inject a RemoteDataSource here
  ProductRepositoryImpl();

  @override
  Future<Either<Failure, Product>> getProduct(String id) async {
    try {
      // Mocked logic for now
      return Right(ProductModel(id: id, name: 'Test', description: '...', price: 0, imageUrl: '...'));
    } catch (e) {
      return const Left(ServerFailure('Failed to fetch data'));
    }
  }

  @override
  Future<Either<Failure, void>> insertProduct(Product product) async {
    try {
      // Logic to send product to API
      return const Right(null);
    } catch (e) {
      return const Left(ServerFailure('Failed to insert'));
    }
  }

  @override
  Future<Either<Failure, void>> updateProduct(Product product) async {
    try {
      return const Right(null);
    } catch (e) {
      return const Left(ServerFailure('Failed to update'));
    }
  }

  @override
  Future<Either<Failure, void>> deleteProduct(String id) async {
    try {
      return const Right(null);
    } catch (e) {
      return const Left(ServerFailure('Failed to delete'));
    }
  }
}