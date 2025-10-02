import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app_dio/core/errors/failures.dart';
import 'package:news_app_dio/core/repos/home_repo.dart';
import 'package:news_app_dio/features/home_screen/models/news_model.dart';

part 'news_state.dart';

class NewsCubit extends Cubit<NewsState> {
  NewsCubit(this.homeRepo) : super(NewsInitial());

  final HomeRepo homeRepo;

  Future<void> fetchNews() async {
    emit(NewsLoading());
    Either<Failure, NewsModel> result = await homeRepo.news();
    result.fold(
      (failure) {
        emit(NewsFailure(failure.errMessage));
      },
      (books) {
        emit(NewsSuccess(books));
      },
    );
  }
}
