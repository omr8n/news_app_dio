// import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:news_app_dio/core/helper/dio_helper.dart';
import 'package:news_app_dio/core/repos/home_repo.dart';
import 'package:news_app_dio/core/repos/home_repo_impl.dart';
// import 'package:news_app_dio/core/services/get_one_services.dart';

final getIt = GetIt.instance;

void setupServiceLocator() {
  getIt.registerSingleton<DioHelper>(DioHelper()); // Inject DioHelper
  getIt.registerSingleton<HomeRepo>(HomeRepoImpl(getIt<DioHelper>()));
 
  // getIt.registerSingleton<AppRouter> ();e
}
