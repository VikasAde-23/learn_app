// import 'dart:convert';

// import 'package:clean_framework/clean_framework.dart';
// import 'package:clean_framework/clean_framework_defaults.dart';
// import 'package:flutter/material.dart';
// import 'package:http/src/response.dart';
// import 'package:learn_app/core/api/service_errors/service_errors.dart';
// import 'package:pricein_flutter/common/routes/routes.dart';
// import 'package:pricein_flutter/core/api/service_errors/service_errors.dart';
// import 'package:pricein_flutter/core/api/user_info/user_info.dart';
// import 'package:pricein_flutter/env/app_config.dart';
// import 'package:pricein_flutter/utils/toast_message.dart';

// import 'model/service_error_response.dart';

// class ResponseHandlerBloc extends Bloc implements ClickServiceResponseHandler {
//   @override
//   void onInvalidRequest() {
//     resetServiceError();
//     _onInvalidRequest();
//   }

//   @override
//   void onInvalidSession() {
//     resetServiceError();
//     _onInvalidSession();
//   }

//   @override
//   void onServerError() {
//     resetServiceError();
//     _onServerError();
//   }

//   @override
//   void onUnexpectedContent(Exception exception) {}

//   @override
//   void onResponseError(Response response) {
//     resetServiceError();
//     _onResponseError(response: response);
//   }

//   @override
//   void onSuccessResponse(Response response) {
//     _onSuccessResponse(response: response);
//   }

//   void _onInvalidSession() async {
//     await UserInfoAPI.clearAllData();
//     Navigator.pushNamedAndRemoveUntil(navigatorKey.currentState!.context,
//         PriceInRoutes.login, (route) => false);
//     ToastMessage.showToastMessage(
//         message: "Your session is expired.",
//         context: navigatorKey.currentState!.context);
//   }

//   void _onResponseError({required Response response}) {
//     ServiceErrorsResponse serviceErrorsResponse =
//         ServiceErrorsResponse.fromJson(jsonDecode(response.body));
//     updateServiceError(serviceErrorsResponse);
//   }

//   void _onSuccessResponse({required Response response}) {
//     ServiceErrorsResponse serviceErrorsResponse =
//         ServiceErrorsResponse.fromJson(jsonDecode(response.body));
//     if (serviceErrorsResponse.responseModel != null) {
//       String description =
//           serviceErrorsResponse.responseModel?.description ?? '';
//       if (description.isEmpty) {
//         description = serviceErrorsResponse.responseModel!.message;
//       }

//       ToastMessage.showSuccessToastMessage(
//           context: navigatorKey.currentState!.context,
//           description: description);
//     }
//   }

//   void _onServerError() {
//     updateSeverError();
//   }

//   void _onInvalidRequest() {
//     updateInvalidRequestError();
//   }

//   @override
//   void onGateWayTimeOut() {
//     updateGateWayTimeOutError();
//   }

//   @override
//   void onServiceUnavailable() {
//     updateServiceUnavailableError();
//   }

//   @override
//   void onNoInterNetConnection() {
//     updateNoInternetConnectivityError();
//   }

//   @override
//   void badGateWay() {
//     // updateBadGateWayError();
//   }
// }

import 'dart:convert';

import 'package:clean_framework/clean_framework.dart';
import 'package:clean_framework/clean_framework_defaults.dart';
import 'package:http/src/response.dart';
import 'package:learn_app/common/enums.dart';
import 'package:learn_app/core/api/service_errors/service_errors.dart';

import 'model/service_error_response.dart';

class ResponseHandlerBloc extends Bloc implements ClickServiceResponseHandler {

  @override
  void onInvalidRequest() {
    resetServiceError();
    _onInvalidRequest();
  }

  @override
  void onInvalidSession() {
    resetServiceError();
    _onInvalidSession();
  }

  @override
  void onServerError() {
    resetServiceError();
    _onServerError();
  }

  @override
  void onUnexpectedContent(Exception exception) {}

  @override
  void onResponseError(Response response) {
    resetServiceError();
    _onResponseError(response: response);
  }

  @override
  void onSuccessResponse(Response response) {
    _onSuccessResponse(response: response);
  }

 void _onInvalidSession() {}

  void _onResponseError({required Response response}) {
    ServiceErrorsResponse serviceErrorsResponse =
        ServiceErrorsResponse.fromJson(jsonDecode(response.body));

    updateServiceError(serviceErrorsResponse);
  }

  void _onSuccessResponse({required Response response}) {
    ServiceErrorsResponse.fromJson(jsonDecode(response.body));
  }

  void _onServerError() {
    updateSeverError();
  }

  void _onInvalidRequest() {
    updateInvalidRequestError();
  }

  @override
  void onGateWayTimeOut() {
    updateGateWayTimeOutError();
  }

  @override
  void onServiceUnavailable() {
    updateServiceUnavailableError();
  }

  @override
  void onNoInterNetConnection() {
    updateNoInternetConnectivityError();
  }

  @override
  void badGateWay() {}
}
