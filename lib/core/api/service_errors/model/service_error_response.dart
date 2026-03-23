import 'package:clean_framework/clean_framework_defaults.dart';

class ServiceErrorsResponse extends JsonResponseModel {
  final ResponseModel? responseModel;

  ServiceErrorsResponse.fromJson(Map<String, dynamic> json)
      : responseModel = json['status'] != null
            ? ResponseModel.fromJson(json['status'])
            : null;

  //Todo remove once error code implementation is done
  ServiceErrorsResponse.fromResponse(Map<String, dynamic> json)
      : responseModel = json['status'] != null
            ? ResponseModel.fromJson(json['status'])
            : null;

  @override
  List<Object?> get props => [];
}

class ResponseModel extends JsonResponseModel {
  final String code;
  final String type;
  final String message;
  final String description;

  ResponseModel.fromJson(Map<String, dynamic> json)
      : code = extractStringField(json, 'code'),
        type = extractStringField(json, 'type'),
        message = extractStringField(json, 'message'),
        description = extractStringField(json, 'description');

  //Todo remove once error code implementation is done
  ResponseModel.fromResponse(Map<String, dynamic> json)
      : code = extractStringField(json, 'status'),
        type = extractStringField(json, ''),
        message = extractStringField(json, 'error'),
        description = extractStringField(json, '');

  @override
  List<Object?> get props => [code, type, message, description];
}
