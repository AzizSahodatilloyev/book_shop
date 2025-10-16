// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:dio/dio.dart' as _i361;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:project/core/services/dio_module.dart' as _i363;
import 'package:project/features/home/data/data_source/home_remote_data_source.dart'
    as _i530;
import 'package:project/features/home/data/repos/home_repo_impl.dart' as _i1008;
import 'package:project/features/home/domain/repositories/home_repo.dart'
    as _i656;
import 'package:project/features/home/presentation/cubit/home_cubit.dart'
    as _i752;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final dioModule = _$DioModule();
    gh.lazySingleton<_i361.Dio>(() => dioModule.dio());
    gh.lazySingleton<_i530.HomeRemoteDataSource>(
      () => _i530.HomeRemoteDataSourceImpl(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i656.HomeRepo>(
      () => _i1008.HomeRepoImpl(gh<_i530.HomeRemoteDataSource>()),
    );
    gh.factory<_i752.HomeCubit>(() => _i752.HomeCubit(gh<_i656.HomeRepo>()));
    return this;
  }
}

class _$DioModule extends _i363.DioModule {}
