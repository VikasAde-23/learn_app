import 'package:clean_framework/clean_framework_defaults.dart';

class PostalCodeResponse extends JsonResponseModel {
  final List<Results>? results;
  final String? status;

  PostalCodeResponse.fromJson(Map<String, dynamic> json)
    : results = json['results'] != null
          ? (json['results'] as List).map((i) => Results.fromJson(i)).toList()
          : null,
      status = extractOptionalField(json, 'status', '');

  @override
  List<Object?> get props => [];
}

class Results extends JsonResponseModel {
  final List<AddressComponents>? addressComponents;

  Results.fromJson(Map<String, dynamic> json)
    : addressComponents = json['address_components'] != null
          ? (json['address_components'] as List)
                .map((i) => AddressComponents.fromJson(i))
                .toList()
          : null;

  @override
  List<Object?> get props => [];
}

class AddressComponents extends JsonResponseModel {
  final String? longName;
  final String? shortName;
  final List<String>? types;

  AddressComponents.fromJson(Map<String, dynamic> json)
    : longName = extractOptionalField(json, 'long_name', ''),
      shortName = extractOptionalField(json, 'short_name', ''),
      types = json['types'].cast<String>();

  @override
  List<Object?> get props => [];
}
