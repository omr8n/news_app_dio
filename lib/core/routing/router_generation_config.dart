import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:news_app_dio/core/cubit/featured_books_cubit/news_cubit.dart';
import 'package:news_app_dio/core/repos/home_repo.dart';
import 'package:news_app_dio/core/routing/app_routes.dart';
import 'package:news_app_dio/core/utils/service_locator.dart';
import 'package:news_app_dio/features/home_screen/home_screen.dart';
// import 'package:news_app_dio/features/home_screen/home_screen.dart';

class RouterGenerationConfig {
  static GoRouter goRouter = GoRouter(
    initialLocation: AppRoutes.homeScreen,
    routes: [
      GoRoute(
        path: AppRoutes.homeScreen,
        name: AppRoutes.homeScreen,
        builder: (context, state) => BlocProvider(
          create: (context) => NewsCubit(getIt.get<HomeRepo>())..fetchNews(),
          child: HomeScreen(),
        ),
      ),
      GoRoute(
        path: AppRoutes.searchScreen,
        name: AppRoutes.searchScreen,
        builder: (context, state) => Container(),
      ),
      GoRoute(
        path: AppRoutes.searchResultScreen,
        name: AppRoutes.searchResultScreen,
        builder: (context, state) => Container(),
      ),
      GoRoute(
        path: AppRoutes.articleDetailsScreen,
        name: AppRoutes.articleDetailsScreen,
        builder: (context, state) => Container(),
      ),
    ],
  );
}
