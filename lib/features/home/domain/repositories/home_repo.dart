import 'package:dartz/dartz.dart';
import 'package:project/core/error/failure.dart';
import 'package:project/features/home/data/models/authors_model.dart';
import 'package:project/features/home/data/models/special_offer_model.dart';
import 'package:project/features/home/data/models/top_of_week_model.dart';
import 'package:project/features/home/data/models/vendor_categories_model.dart';
import 'package:project/features/home/data/models/vendors_model.dart';

abstract class HomeRepo {
  const HomeRepo();
  Future<Either<Failure, List<AuthorsModel>>> getAuthors();
  Future<Either<Failure, List<SpecialOfferModel>>> getSpecialOffers();
  Future<Either<Failure, List<TopOfWeekModel>>> getBooks();
  Future<Either<Failure, List<VendorCategoriesModel>>> getVendorCategories();
  Future<Either<Failure, List<VendorsModel>>> getVendors(int categoryId);
}
