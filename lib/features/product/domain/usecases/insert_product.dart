import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/product.dart';
import '../repositories/product_repository.dart';

class InsertProduct {
  final ProductRepository repository;
  InsertProduct(this.repository);

  Future<Either<Failure, void>> execute(Product product) async {
    return await repository.insertProduct(product);
  }
}