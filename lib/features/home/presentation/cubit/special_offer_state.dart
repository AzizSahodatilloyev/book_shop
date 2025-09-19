part of 'special_offer_cubit.dart';

abstract class SpecialOfferState {
  const SpecialOfferState();
}

class SpecialOfferInitial extends SpecialOfferState {
  const SpecialOfferInitial();
}

class SpecialOfferLoading extends SpecialOfferState {
  const SpecialOfferLoading();
}

class SpecialOfferError extends SpecialOfferState {
  final String error;
  const SpecialOfferError({required this.error});
}

class SpecialOfferSuccess extends SpecialOfferState {
  final List<SpecialOfferModel> books;
  const SpecialOfferSuccess({required this.books});
}
