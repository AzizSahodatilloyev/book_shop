import 'package:dartz/dartz.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:project/core/error/failure.dart';
import 'package:project/features/home/data/models/authors_model.dart';
import 'package:project/features/home/data/models/special_offer_model.dart';
import 'package:project/features/home/data/models/top_of_week_model.dart';
import 'package:project/features/home/data/models/vendor_categories_model.dart';
import 'package:project/features/home/data/models/vendors_model.dart';
import 'package:project/features/home/domain/repositories/home_repo.dart';

part 'home_state.dart';

@injectable 
class HomeCubit extends Cubit<HomeState> {
  HomeCubit(this._repo) : super(const HomeInitial());
  final HomeRepo _repo;

  Future<void> getOffers() async {
    emit(const HomeLoading());
    final Either<Failure, List<SpecialOfferModel>> result = await _repo
        .getSpecialOffers();
    result.fold(
      (failure) => emit(HomeError(error: failure.message)),
      (specialOffers) => emit(HomeSuccess(message: specialOffers)),
    );
  }

  Future<void> getBooks() async {
    emit(const HomeLoading());
    final Either<Failure, List<TopOfWeekModel>> result = await _repo.getBooks();
    result.fold(
      (failure) => emit(HomeError(error: failure.message)),
      (books) => emit(HomeSuccess(message: books)),
    );
  }

  Future<void> getVendorCategories() async {
    emit(const HomeLoading());
    final Either<Failure, List<VendorCategoriesModel>> result = await _repo
        .getVendorCategories();
    result.fold(
      (failure) => emit(HomeError(error: failure.message)),
      (vendorCategories) => emit(HomeSuccess(message: vendorCategories)),
    );
  }

  Future<void> getVendors(int categoryId) async {
    emit(const HomeLoading());
    final Either<Failure, List<VendorsModel>> result = await _repo.getVendors(
      categoryId,
    );
    result.fold(
      (failure) => emit(HomeError(error: failure.message)),
      (vendors) => emit(HomeSuccess(message: vendors)),
    );
  }

  Future<void> getAuthors() async {
    emit(const HomeLoading());
    final Either<Failure, List<AuthorsModel>> result = await _repo.getAuthors();
    result.fold(
      (failure) => emit(HomeError(error: failure.message)),
      (authors) => emit(HomeSuccess(message: authors)),
    );
  }
}
