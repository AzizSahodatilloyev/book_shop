import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:project/core/error/exception.dart';
import 'package:project/core/error/failure.dart';
import 'package:project/features/home/data/data_source/home_remote_data_source.dart';
import 'package:project/features/home/data/models/authors_model.dart';
import 'package:project/features/home/data/models/special_offer_model.dart';
import 'package:project/features/home/data/models/top_of_week_model.dart';
import 'package:project/features/home/data/models/vendor_categories_model.dart';
import 'package:project/features/home/data/models/vendors_model.dart';
import 'package:project/features/home/domain/repositories/home_repo.dart';

@LazySingleton(as: HomeRepo)
class HomeRepoImpl extends HomeRepo {
  const HomeRepoImpl(this._dataSource);
  final HomeRemoteDataSource _dataSource;

  @override
  Future<Either<Failure, List<AuthorsModel>>> getAuthors() async {
    try {
      final result = await _dataSource.getAuthors();
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailue(message: e.message));
    } catch (e) {
      return Left(UnexpectedFailure(message: "Please contact to devs: $e"));
    }
  }

  @override
  Future<Either<Failure, List<SpecialOfferModel>>> getSpecialOffers() async {
    try {
      final result = await _dataSource.getSpeccialOffers();
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailue(message: e.message));
    } catch (e) {
      return Left(UnexpectedFailure(message: "Please contact to devs: $e"));
    }
  }

  @override
  Future<Either<Failure, List<TopOfWeekModel>>> getBooks() async {
    try {
      final result = await _dataSource.getBooks();
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailue(message: e.message));
    } catch (e) {
      return Left(UnexpectedFailure(message: "Please contact to devs: $e"));
    }
  }

  @override
  Future<Either<Failure, List<VendorCategoriesModel>>>
  getVendorCategories() async {
    try {
      final result = await _dataSource.getVendorCategories();
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailue(message: e.message));
    } catch (e) {
      return Left(UnexpectedFailure(message: "Please contact to devs: $e"));
    }
  }

  @override
  Future<Either<Failure, List<VendorsModel>>> getVendors(int categoryId) async {
    try {
      final result = await _dataSource.getVendors(categoryId);
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailue(message: e.message));
    } catch (e) {
      return Left(UnexpectedFailure(message: "Please contact to devs: $e"));
    }
  }
}
