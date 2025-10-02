import 'package:dartz/dartz.dart';

import 'package:dio/dio.dart';
import 'package:news_app_dio/core/constants/api_endpoints.dart';
import 'package:news_app_dio/core/constants/constants.dart';
import 'package:news_app_dio/core/helper/dio_helper.dart';
import 'package:news_app_dio/core/repos/home_repo.dart';
import 'package:news_app_dio/core/services/get_one_services.dart';
import 'package:news_app_dio/features/home_screen/models/news_model.dart';

import '../../../../core/errors/failures.dart';
// import '../models/book_model/book_model.dart';

class HomeRepoImpl implements HomeRepo {
  final DioHelper dioHelper;

  HomeRepoImpl(this.dioHelper);
  @override
  Future<Either<Failure, NewsModel>> news() async {
    try {
      final data = await DioHelper().getRequest(
        endPoint: ApiEndpoints.topHeadlinesEndpoint,
        query: {"apiKey": AppConstants.newsApiKey, "country": "us"},
      );
      final NewsModel news = NewsModel.fromJson(data as Map<String, dynamic>);
      //   List<NewsModel> books = [];
      // for (Map<String, dynamic> item in data['articles']) {
      //   books.add(NewsModel.fromJson(item));
      // }

      return right(news);
    } catch (e) {
      if (e is DioException) {
        return left(ServerFailure.fromDioError(e));
      }
      return left(ServerFailure(e.toString()));
    }
  }
}
