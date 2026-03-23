import 'dart:convert';
import 'dart:io';

import 'package:learn_app/common/features/partners/add_partners/address/api/postal_code_response.dart';
import 'package:learn_app/core/locator/learn_app_locator.dart';

class GetPostalCodeDataAPI {
  static Future<PostalCodeResponse?> request({required String pinCode}) async {
    try {
      String _apiKey = 'AIzaSyBw-hcIThiKSrWzF5Y9EzUSkfyD8T1DT4A';
      var client = HttpClient();
      var uri = Uri.parse(
        'https://maps.googleapis.com/maps/api/geocode/json?address=$pinCode&key=$_apiKey',
      );
      var request = await client.getUrl(uri);
      var response = await request.close();
      var responseBody = await response.transform(utf8.decoder).join();
      return PostalCodeResponse.fromJson(json.decode(responseBody));
    } catch (exception) {
      logger().debug(exception);
      return null;
    }
  }
}
