import 'dart:developer';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:news_app_dio/core/cubit/featured_books_cubit/news_cubit.dart';

import 'package:news_app_dio/core/services/get_one_services.dart';
import 'package:news_app_dio/core/styles/app_text_styles.dart';
import 'package:news_app_dio/core/widgets/spacing_widgets.dart';
// import 'package:news_app_dio/features/home_screen/models/news_model.dart';

import 'package:news_app_dio/features/home_screen/widgets/article_card_widget.dart';
import 'package:news_app_dio/features/home_screen/widgets/custom_category_item_widget.dart';
import 'package:news_app_dio/features/home_screen/widgets/top_headline_item_widget.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    // جلب الأخبار عند تحميل الشاشة
    // context.read<NewsCubit>().fetchNews();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xffE9EEFA),
        toolbarHeight: 120.h,
        title: Text("explore".tr(), style: AppTextStyles.titlesStyles),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.search, color: Color(0xff231F20)),
          ),
        ],
      ),
      body: BlocConsumer<NewsCubit, NewsState>(
        listener: (context, state) {
          if (state is NewsFailure) {
            log(state.errMessage);
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(state.errMessage)));
          }
        },
        builder: (context, state) {
          if (state is NewsLoading) {
            return const Center(
              child: CircularProgressIndicator(color: Colors.black),
            );
          }

          if (state is NewsSuccess) {
            final news = state.news;

            if (news.totalResults == 0) {
              return Center(child: Text("no_results".tr()));
            }

            return Column(
              children: [
                const HeightSpace(16),
                Padding(
                  padding: EdgeInsetsDirectional.only(start: 32.w),
                  child: SizedBox(
                    height: 40.h,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      physics: const BouncingScrollPhysics(),
                      children: [
                        CustomCategoryItemWidget(title: "travel".tr()),
                        CustomCategoryItemWidget(title: "technology".tr()),
                        CustomCategoryItemWidget(title: "business".tr()),
                        CustomCategoryItemWidget(title: "entertainment".tr()),
                      ],
                    ),
                  ),
                ),
                const HeightSpace(24),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 32.w),
                  child: Column(
                    children: [
                      TopHeadlineItemWidget(
                        imageUrl: news.articles![0].urlToImage,
                        title: news.articles![0].title ?? "",
                        authorName: news.articles![0].author ?? "",
                        date: DateFormat(
                          'yyyy-MM-dd – kk:mm',
                        ).format(news.articles![0].publishedAt!),
                      ),
                    ],
                  ),
                ),
                const HeightSpace(24),
                Expanded(
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 32.w),
                    child: ListView.builder(
                      itemCount: news.articles!.length,
                      itemBuilder: (context, index) {
                        final article = news.articles![index];
                        return ArticleCardWidget(
                          title: article.title ?? "",
                          authorName: article.author ?? "",
                          date: DateFormat(
                            'yyyy-MM-dd – kk:mm',
                          ).format(article.publishedAt!),
                          imageUrl: article.urlToImage,
                        );
                      },
                    ),
                  ),
                ),
              ],
            );
          }

          return Center(child: Text("Something went wrong"));
        },
      ),

      // body: FutureBuilder(
      //   future: GetOneServices().getOneNews(),
      //   builder: (context, snapshot) {
      //     if (snapshot.connectionState == ConnectionState.waiting) {
      //       return const Center(
      //         child: CircularProgressIndicator(color: Colors.black),
      //       );
      //     }

      //     if (snapshot.hasError) {
      //       return Center(child: Text(snapshot.error.toString()));
      //     }

      //     if (snapshot.hasData) {
      //       NewsModel news = snapshot.data!;
      //       if (news.totalResults == 0) {
      //         return Center(child: Text("no_results".tr()));
      //       }
      //       return Column(
      //         children: [
      //           const HeightSpace(16),
      //           Padding(
      //             padding: EdgeInsetsDirectional.only(start: 32.w),
      //             child: SizedBox(
      //               height: 40.h,
      //               child: ListView(
      //                 scrollDirection: Axis.horizontal,
      //                 physics: const BouncingScrollPhysics(),
      //                 children: [
      //                   CustomCategoryItemWidget(title: "travel".tr()),
      //                   CustomCategoryItemWidget(title: "technology".tr()),
      //                   CustomCategoryItemWidget(title: "business".tr()),
      //                   CustomCategoryItemWidget(title: "entertainment".tr()),
      //                 ],
      //               ),
      //             ),
      //           ),
      //           const HeightSpace(24),
      //           Padding(
      //             padding: EdgeInsets.symmetric(horizontal: 32.w),
      //             child: Column(
      //               children: [
      //                 TopHeadlineItemWidget(
      //                   imageUrl: news.articles![0].urlToImage,
      //                   // imageUrl:
      //                   //     "https://www.cnet.com/a/img/resize/bde1b8ca1b9373b61bbf9d3e113a81ac76297b51/hub/2024/09/13/0df30744-a33f-4c6e-b58c-a90d7a914089/apple-iphone-16-2815.jpg?auto=webp&height=500",
      //                   title: news.articles![0].title ?? "",
      //                   authorName: news.articles![0].author ?? "",
      //                   date: DateFormat(
      //                     'yyyy-MM-dd – kk:mm',
      //                   ).format(news.articles![0].publishedAt!),
      //                 ),
      //               ],
      //             ),
      //           ),
      //           const HeightSpace(24),
      //           Expanded(
      //             child: Padding(
      //               padding: EdgeInsets.symmetric(horizontal: 32.w),
      //               child: ListView.builder(
      //                 itemCount: news.articles!.length,
      //                 itemBuilder: (context, index) {
      //                   Article article = news.articles![index];
      //                   return ArticleCardWidget(
      //                     title: article.title ?? "",
      //                     authorName: article.author ?? "",
      //                     date: DateFormat(
      //                       'yyyy-MM-dd – kk:mm',
      //                     ).format(article.publishedAt!),
      //                     imageUrl: article.urlToImage,
      //                   );
      //                 },
      //               ),
      //             ),
      //           ),
      //         ],
      //       );
      //     }

      //     return Center(child: Text("Something went wrong"));
      //   },
      // ),
    );
  }
}
