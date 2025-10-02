// // import 'dart:developer';

// // import 'package:news_app_dio/core/constants/constants.dart';
// // import 'package:news_app_dio/core/constants/api_endpoints.dart';
// // import 'package:news_app_dio/core/helper/dio_helper.dart';
// // import 'package:news_app_dio/features/home_screen/models/news_model.dart';

// // class GetOneServices {
// //   Future<NewsModel> getOneNews() async {
// //     try {
// //       final response = await DioHelper.getRequest(
// //         endPoint: ApiEndpoints.topHeadlinesEndpoint,
// //         query: {"apiKey": AppConstants.newsApiKey, "country": "us"},
// //       );

// //       if (response.statusCode == 200) {
// //         NewsModel news = NewsModel.fromJson(response.data);
// //         log(news.totalResults.toString());
// //         return news;
// //       }
// //     } catch (e) {
// //       log(e.toString());
// //       return Future.error(e.toString());
// //     }
// //   }
// // }
// import 'dart:developer';

// import 'package:news_app_dio/core/constants/constants.dart';
// import 'package:news_app_dio/core/constants/api_endpoints.dart';
// import 'package:news_app_dio/core/helper/dio_helper.dart';
// import 'package:news_app_dio/features/home_screen/models/news_model.dart';

// class GetOneServices {
//   Future<NewsModel> getOneNews() async {
//     try {
//       final response = await DioHelper().getRequest(
//         endPoint: ApiEndpoints.topHeadlinesEndpoint,
//         query: {"apiKey": AppConstants.newsApiKey, "country": "us"},
//       );

//       if (response.statusCode == 200) {
//         final news = NewsModel.fromJson(response.data);
//         log("Total results: ${news.totalResults}");
//         return news;
//       } else {
//         throw Exception(
//           "Failed to load news. Status code: ${response.statusCode}",
//         );
//       }
//     } catch (e, stackTrace) {
//       log("Error while fetching news: $e", stackTrace: stackTrace);
//       throw Exception("Error while fetching news: $e");
//     }
//   }
// }
