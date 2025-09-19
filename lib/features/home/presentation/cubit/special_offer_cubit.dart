import 'package:dartz/dartz.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project/core/error/failure.dart';
import 'package:project/features/home/data/models/special_offer_model.dart';
import 'package:project/features/home/data/repos/special_offer_repo.dart';
part 'special_offer_state.dart';

class SpecialOfferCubit extends Cubit<SpecialOfferState> {
  SpecialOfferCubit() : super(const SpecialOfferInitial());

  Future<void> getBooks() async {
    emit(const SpecialOfferLoading());
    final Either<Failure, List<SpecialOfferModel>> result =
        await SpecialOfferRepo().getBooks();
    result.fold(
      (failure) => emit(SpecialOfferError(error: failure.message)),
      (books) => emit(SpecialOfferSuccess(books: books)),
    );
  }
}
