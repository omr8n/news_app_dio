import 'package:dartz/dartz.dart';
import 'package:news_app_dio/features/home_screen/models/news_model.dart';

import '../../../../core/errors/failures.dart';
// import '../models/book_model/book_model.dart';

abstract class HomeRepo {
  Future<Either<Failure, NewsModel>> news();
}
