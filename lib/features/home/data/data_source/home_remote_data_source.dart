import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:project/core/api/api.dart';
import 'package:project/core/error/exception.dart';
import 'package:project/core/services/error_handler.dart';
import 'package:project/features/home/data/models/authors_model.dart';
import 'package:project/features/home/data/models/special_offer_model.dart';
import 'package:project/features/home/data/models/top_of_week_model.dart';
import 'package:project/features/home/data/models/vendor_categories_model.dart';
import 'package:project/features/home/data/models/vendors_model.dart';

abstract class HomeRemoteDataSource {
  const HomeRemoteDataSource();
  Future<List<AuthorsModel>> getAuthors();
  Future<List<SpecialOfferModel>> getSpeccialOffers();
  Future<List<TopOfWeekModel>> getBooks();
  Future<List<VendorCategoriesModel>> getVendorCategories();
  Future<List<VendorsModel>> getVendors(int categoryId);
}

@LazySingleton(as: HomeRemoteDataSource)
class HomeRemoteDataSourceImpl extends HomeRemoteDataSource {
  final Dio _dioClient;
  const HomeRemoteDataSourceImpl(this._dioClient);

  @override
  Future<List<AuthorsModel>> getAuthors() async {
    final response = await _dioClient.get(Api.authors);
    if (response.statusCode == 200) {
      final List data = response.data;
      return data.map((e) => AuthorsModel.fromJson(e)).toList();
    } else {
      final data = response.data;
      throw ServerException(parseDjangoError(data));
    }
  }

  @override
  Future<List<SpecialOfferModel>> getSpeccialOffers() async {
    final response = await _dioClient.get(Api.specialOffers);
    if (response.statusCode == 200) {
      final List data = response.data;
      return data.map((e) => SpecialOfferModel.fromJson(e)).toList();
    } else {
      final data = response.data;
      throw ServerException(parseDjangoError(data));
    }
  }

  @override
  Future<List<TopOfWeekModel>> getBooks() async {
    final response = await _dioClient.get(Api.topOfWeek);
    if (response.statusCode == 200) {
      final List data = response.data;
      return data.map((e) => TopOfWeekModel.fromJson(e)).toList();
    } else {
      final data = response.data;
      throw ServerException(parseDjangoError(data));
    }
  }

  @override
  Future<List<VendorCategoriesModel>> getVendorCategories() async {
    final response = await _dioClient.get(Api.vendorCategories);
    if (response.statusCode == 200) {
      final List data = response.data;
      return data.map((e) => VendorCategoriesModel.fromJson(e)).toList();
    } else {
      final data = response.data;
      throw ServerException(parseDjangoError(data));
    }
  }

  @override
  Future<List<VendorsModel>> getVendors(int categoryId) async {
    final response = await _dioClient.get(
      Api.vendors,
      queryParameters: {"category": categoryId.toString()},
    );
    if (response.statusCode == 200) {
      final List data = response.data;

      return data.map((e) => VendorsModel.fromJson(e)).toList();
    } else {
      final data = response.data;
      throw ServerException(parseDjangoError(data));
    }
  }
}
