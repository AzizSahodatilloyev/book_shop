// import 'package:dio/dio.dart';
// import 'package:get_it/get_it.dart';
// import 'package:project/core/services/dio_handler.dart';
// import 'package:project/features/home/data/data_source/home_remote_data_source.dart';
// import 'package:project/features/home/data/repos/home_repo_impl.dart';
// import 'package:project/features/home/domain/repositories/home_repo.dart';
// import 'package:project/features/home/presentation/cubit/home_cubit.dart';

// final sl = GetIt.instance;

// Future<void> init() async {
//   // Dio
//   sl.registerLazySingleton<Dio>(() => DioClient.dio);

//   // Data Source
//   sl.registerLazySingleton<HomeRemoteDataSource>(
//     () => HomeRemoteDataSourceImpl(sl()),
//   );

//   // Repositories
//   sl.registerLazySingleton<HomeRepo >(() => HomeRepoImpl(sl()));

//   // Cubit
//   sl.registerFactory<HomeCubit>(() => HomeCubit(sl()));
// }

// //  HomeCubit(
// // HomeRepoImpl(HomeRemoteDataSourceImpl(DioClient.dio))
