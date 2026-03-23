T extractRequiredField<T>(Map<String, dynamic> json, String field) {
  if (json[field] == null || (json[field] is String && json[field].isEmpty))
    throw MissingRequiredFieldException(field);
  return json[field];
}

T extractRequiredObject<T>(Map<String, dynamic> json, String field,
    Function(Map<String, dynamic>) parseCallback) {
  if (json[field] == null) throw MissingRequiredFieldException(field);
  if (!(json[field] is Map<String, dynamic>))
    throw FieldIsNotAnObjectException(field);
  return parseCallback(json[field]);
}

List<T> extractRequiredList<T>(Map<String, dynamic> json, String field,
    Function(Map<String, dynamic>) parseCallback) {
  if (json[field] == null) throw MissingRequiredFieldException(field);
  if (!(json[field] is List)) throw FieldIsNotAListException(field);
  return parseCallback(json[field]);
}

List<T> extractRequiredNonEmptyList<T>(Map<String, dynamic> json, String field,
    Function(Map<String, dynamic>) parseCallback) {
  final List list = extractRequiredList(json, field, parseCallback);
  if (list.isEmpty) throw FieldIsAnEmptyListException(field);
  return parseCallback(json[field]);
}

T extractOptionalField<T>(
    Map<String, dynamic> json, String field, T defaultValue) {
  return json[field] ?? defaultValue;
}

T extractIntField<T>(Map<String, dynamic> json, String field) {
  return json[field] ?? 0;
}

String extractIntToStringField<T>(Map<String, dynamic> json, String field) {
  String _fieldValue = '';
  if (json[field] != null) {
    int _value = json[field];
    if (_value > 0) {
      _fieldValue = _value.toString();
    }
  } else {
    _fieldValue = json[field] ?? '';
  }

  return _fieldValue;
}

T extractDoubleField<T>(Map<String, dynamic> json, String field) {
  return json[field] ?? 0.0;
}

T extractStringField<T>(Map<String, dynamic> json, String field) {
  return json[field] ?? '';
}

T extractBoolField<T>(Map<String, dynamic> json, String field) {
  return json[field] ?? false;
}

//Todo Remove once Parsing issues fixed at BE
double extractRunTypeField<T>(Map<String, dynamic> json, String field) {
  var filedValue = 0.0;
  if (json[field].runtimeType == int) {
    filedValue = double.tryParse(json[field].toString()) ?? 0;
  } else {
    filedValue = json[field] ?? 0;
  }
  return filedValue;
}

T extractParsingRunTypeField<T>(
    Map<String, dynamic> json, String field, T defaultValue) {
  var filedValue;
  if (json[field].runtimeType == int) {
    filedValue = json[field].toString();
  } else {
    filedValue = json[field] ?? defaultValue;
  }
  return filedValue;
}

class MissingRequiredFieldException implements Exception {
  final String field;
  const MissingRequiredFieldException(this.field);

  @override
  String toString() => 'Missing Required Field: $field';
}

class FieldIsNotAnObjectException implements Exception {
  final String field;
  const FieldIsNotAnObjectException(this.field);

  @override
  String toString() => 'Field is not an Object: $field';
}

class FieldIsNotAListException implements Exception {
  final String field;
  const FieldIsNotAListException(this.field);

  @override
  String toString() => 'Field is not a List: $field';
}

class FieldIsAnEmptyListException implements Exception {
  final String field;
  const FieldIsAnEmptyListException(this.field);

  @override
  String toString() => 'Field is an empty List: $field';
}
