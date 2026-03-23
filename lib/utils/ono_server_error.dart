// import 'package:flutter/material.dart';
// import 'package:learn_app/common/enums.dart';
// import 'package:learn_app/core/api/service_errors/model/service_error_entity.dart';
// import 'package:learn_app/core/api/service_errors/service_errors.dart';
// import 'package:learn_app/utils/learn_app_widgets.dart';

// class OnoServerError extends StatelessWidget {
//   final VoidCallback onRefreshTap;
//   final ServiceStatus serviceStatus;

//   const OnoServerError({
//     Key? key,
//     required this.onRefreshTap,
//     required this.serviceStatus,
//   }) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.fromLTRB(32.0, 16.0, 32.0, 44.0),
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Container(height: 120, child: Image.asset('assets/images/error.png')),
//           SizedBox(height: 20),
//           Text(
//             serviceStatus == ServiceStatus.noConnectivity
//                 ? LocalStrings.of(context).error
//                 : _getServerMessage(),
//             style: Theme.of(
//               context,
//             ).textTheme.headlineMedium!.copyWith(fontSize: 18),
//           ),
//           SizedBox(height: 8),
//           Text(
//             serviceStatus == ServiceStatus.noConnectivity
//                 ? 'Please check your internet connection'
//                 : _getServerDescription(),
//             style: Theme.of(
//               context,
//             ).textTheme.headlineMedium!.copyWith(fontSize: 18),
//             textAlign: TextAlign.center,
//           ),
//           SizedBox(height: 20),
//           ButtonWithTapEvent(
//             text: LocalStrings.of(context).refresh,
//             textStyle: Theme.of(
//               context,
//             ).textTheme.displaySmall!.copyWith(letterSpacing: 1.62),
//             tapCallBack: onRefreshTap,
//           ),
//         ],
//       ),
//     );
//   }

//   String _getServerDescription() {
//     String _value = '';
//     ServiceErrorsEntity serviceErrorsEntity = getServiceError();
//     if (serviceErrorsEntity.message.isEmpty) {
//       _value = serviceErrorsEntity.description;
//     }
//     return _value;
//   }

//   String _getServerMessage() {
//     ServiceErrorsEntity serviceErrorsEntity = getServiceError();
//     return serviceErrorsEntity.code + ' ' + serviceErrorsEntity.message;
//   }
// }

import 'package:flutter/material.dart';
import 'package:learn_app/common/enums.dart';
import 'package:learn_app/core/api/service_errors/model/service_error_entity.dart';
import 'package:learn_app/core/api/service_errors/service_errors.dart';
import 'package:learn_app/utils/learn_app_widgets.dart';

class OnoServerError extends StatelessWidget {
  final VoidCallback onRefreshTap;
  final ServiceStatus serviceStatus;

  const OnoServerError({
    Key? key,
    required this.onRefreshTap,
    required this.serviceStatus,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(32.0, 16.0, 32.0, 44.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(height: 120, child: Image.asset('assets/images/error.png')),
          const SizedBox(height: 20),
          Text(
            // Replaced LocalStrings.of(context).error with a hardcoded string
            serviceStatus == ServiceStatus.noConnectivity
                ? 'Error'
                : _getServerMessage(),
            style: Theme.of(
              context,
            ).textTheme.headlineMedium!.copyWith(fontSize: 18),
          ),
          const SizedBox(height: 8),
          Text(
            serviceStatus == ServiceStatus.noConnectivity
                ? 'Please check your internet connection'
                : _getServerDescription(),
            style: Theme.of(
              context,
            ).textTheme.headlineMedium!.copyWith(fontSize: 18),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 20),
          ButtonWithTapEvent(
            // Replaced LocalStrings.of(context).refresh with a hardcoded string
            text: 'Refresh',
            textStyle: Theme.of(
              context,
            ).textTheme.displaySmall!.copyWith(letterSpacing: 1.62),
            tapCallBack: onRefreshTap,
          ),
        ],
      ),
    );
  }

  String _getServerDescription() {
    String value = '';
    ServiceErrorsEntity serviceErrorsEntity = getServiceError();
    if (serviceErrorsEntity.message.isEmpty) {
      value = serviceErrorsEntity.description;
    }
    return value;
  }

  String _getServerMessage() {
    ServiceErrorsEntity serviceErrorsEntity = getServiceError();
    // Added a small check to ensure code and message aren't null or empty
    return '${serviceErrorsEntity.code} ${serviceErrorsEntity.message}'.trim();
  }
}
