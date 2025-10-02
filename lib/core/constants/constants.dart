import 'package:flutter_dotenv/flutter_dotenv.dart';

class AppConstants {
  static String newsApiKey = dotenv.get(newsApiKey);
}
