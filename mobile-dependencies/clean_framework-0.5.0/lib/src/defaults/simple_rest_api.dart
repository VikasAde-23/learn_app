import 'dart:async';
import 'dart:convert';

import 'package:clean_framework/clean_framework.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart';

import 'http_client/cross_client.dart'
    if (dart.library.io) 'http_client/io_client.dart';

/// A simple rest api where the response is generally obtained in plain string form.
class SimpleRestApi extends RestApi {
  /// The base url.
  final String baseUrl;
  final ClickServiceResponseHandler handler;

  /// Whether to trust self-signed certificates or not.
  ///
  /// Defaults to false.
  final bool trustSelfSigned;

  Client _httpClient;

  FlutterSecureStorage secureStorage;

  /// Creates a SimpleRestApi.
  SimpleRestApi(
      {this.baseUrl = 'http://127.0.0.1:8080/service/',
      this.trustSelfSigned = false,
      required this.handler,
      Client? httpClient,
      FlutterSecureStorage? secureStorage})
      : _httpClient = httpClient ?? createHttpClient(trustSelfSigned),
        secureStorage = secureStorage ?? FlutterSecureStorage();

  @override
  Future<RestResponse<String>> requestBinary({
    required RestMethod method,
    required String path,
    Map<String, dynamic> requestBody = const {},
  }) {
    return request(method: method, path: path, requestBody: requestBody);
  }

  @override
  Future<RestResponse<String>> request({
    required RestMethod method,
    required String path,
    Map<String, dynamic> requestBody = const {},
    bool isMultiPart = false,
  }) async {
    assert(path.isNotEmpty);

    bool isCallHandler = _getIsCallHandlerStatus(requestBody);

    Response? response;
    String fullUrl = baseUrl + path;
    requestBody = _getUpdatedRequestBody(requestBody);
    print('request url  ${fullUrl} request body ${requestBody}');
    try {
      switch (method) {
        case RestMethod.get:
          response = await _get(
            fullUrl,
            data: requestBody,
          );
          break;
        case RestMethod.post:
          response =
              await _post(fullUrl, data: requestBody, isMultiPart: isMultiPart);
          break;
        case RestMethod.put:
          response =
              await _put(fullUrl, data: requestBody, isMultiPart: isMultiPart);
          break;
        case RestMethod.delete:
          response = await _delete(fullUrl, data: requestBody);
          break;
        case RestMethod.patch:
          response = await _patch(fullUrl, data: requestBody);
          break;
      }

      Locator().logger.debug(
          'response status code ${response.statusCode} ,response body ${response.body}');
      String utf8Body = Utf8Decoder().convert(response.bodyBytes);
      _handleResponseStatus(response, isCallHandler);
      return RestResponse<String>(
        type: getResponseTypeFromCode(response.statusCode),
        uri: _getUriUrl(fullUrl),
        content: utf8Body,
      );
    } on ClientException {
      handler.onNoInterNetConnection();
      return RestResponse<String>(
        type: getResponseTypeFromCode(response?.statusCode),
        uri: _getUriUrl(fullUrl),
        content: response?.body ?? '',
      );
    } catch (e) {
      return RestResponse<String>(
        type: RestResponseType.unknown,
        uri: _getUriUrl(fullUrl),
        content: '',
      );
    }
  }

  Future<Response> _get(url, {dynamic data}) async {
    Map? filteredData;
    if (data is Map) {
      filteredData = Map.from(data);

      /// to set path params
      data.forEach((key, value) {
        if (url.contains('{$key}')) {
          url = url.replaceAll('{$key}', value.toString());
          filteredData?.remove(key);
        }
      });

      if (filteredData.isNotEmpty) {
        url = url + '?';

        /// to set query params
        filteredData.forEach((key, value) {
          url = url + '$key=$value';
          if (filteredData!.length > 1) {
            url = url + '&';
          }
        });
      }

      if (filteredData.isEmpty) {
        filteredData = null;
        data = null;
      }
    }
    Future<Response> response = _httpClient.get(
      _getUriUrl(url),
      headers: await _getHeaders(),
    );
    return response;
  }

  Future<Response> _post(url, {dynamic data, bool isMultiPart = false}) async {
    Map? filteredData;
    if (data is Map) {
      filteredData = Map.from(data);

      /// to set path params
      data.forEach((key, value) {
        if (url.contains('{$key}')) {
          url = url.replaceAll('{$key}', value.toString());
          filteredData?.remove(key);
        }
      });

      //Todo revise later
      // /// to set query params
      // if (filteredData['isQuery'] != null) {
      //   filteredData.forEach((key, value) {
      //     if (key != 'isQuery') {
      //       url = url + '?$key=$value';
      //     }
      //   });
      //   filteredData.remove('isQuery');
      // }
      if (filteredData.isEmpty) {
        filteredData = null;
        data = null;
      }
    }
    Future<Response> response;
    if (isMultiPart) {
      response = _makeMultiPartService(
        url: url,
        requestBody: filteredData ?? data,
        restMethod: 'POST',
      );
    } else {
      response = _httpClient.post(
        _getUriUrl(url),
        body: jsonEncode(filteredData ?? data),
        headers: await _getHeaders(),
      );
    }
    return response;
  }

  Future<List<MultipartFile>> _getMultiPartFileList({
    required dynamic requestBody,
  }) async {
    List<MultipartFile> multiPartList = [];
    for (String key in requestBody.keys) {
      //todo will look into it
      if (key == 'file') {
        for (String file in requestBody[key]) {
          MultipartFile multipartFile = await MultipartFile.fromPath(
            key,
            file,
          );
          multiPartList.add(multipartFile);
        }
      }
    }
    return multiPartList;
  }

  Future<Response> _makeMultiPartService(
      {required String restMethod,
      required String url,
      required dynamic requestBody}) async {
    MultipartRequest request = MultipartRequest(
      restMethod,
      _getUriUrl(url),
    );
    request.headers.addAll(await _getHeaders());
    List<MultipartFile> multiPartList =
        await _getMultiPartFileList(requestBody: requestBody);
    request.files.addAll(multiPartList);
    requestBody.forEach((key, value) {
      //Todo will look into it
      if (key != 'file') {
        request.fields.putIfAbsent(key, () => value);
      }
    });

    StreamedResponse streamedResponse = await request.send();
    Response response = await Response.fromStream(streamedResponse);
    return response;
  }

  Future<Response> _put(url, {dynamic data, bool isMultiPart = false}) async {
    Map? filteredData;

    if (data is Map) {
      filteredData = Map.from(data);
      data.forEach((key, value) {
        dynamic valueType;
        if (value.runtimeType == int) {
          valueType = value.toString();
        } else {
          valueType = value;
        }
        if (url.contains('{$key}')) {
          url = url.replaceAll('{$key}', valueType);
          filteredData?.remove(key);
        }
      });
      if (filteredData.isEmpty) {
        filteredData = null;
        data = null;
      }
    }

    Future<Response> response;
    if (isMultiPart) {
      response = _makeMultiPartService(
          url: url, requestBody: filteredData ?? data, restMethod: 'PUT');
    } else {
      response = _httpClient.put(
        _getUriUrl(url),
        body: jsonEncode(filteredData ?? data),
        headers: await _getHeaders(),
      );
    }
    return response;
  }

  Future<Response> _delete(url, {dynamic data}) async {
    Map? filteredData;

    if (data is Map) {
      filteredData = Map.from(data);
      data.forEach((key, value) {
        if (url.contains('{$key}')) {
          url = url.replaceAll('{$key}', value);
          filteredData?.remove(key);
        }
      });
      if (filteredData.isEmpty) {
        filteredData = null;
        data = null;
      }
    }
    Future<Response> response = _httpClient.delete(
      _getUriUrl(url),
      headers: await _getHeaders(),
      body: jsonEncode(filteredData ?? data),
    );
    return response;
  }

  Future<Response> _patch(url, {dynamic data}) async {
    Map? filteredData;

    if (data is Map) {
      filteredData = Map.from(data);
      data.forEach((key, value) {
        if (url.contains('{$key}')) {
          url = url.replaceAll('{$key}', value);
          filteredData?.remove(key);
        }
      });
      if (filteredData.isEmpty) {
        filteredData = null;
        data = null;
      }
    }
    Future<Response> response = _httpClient.patch(
      _getUriUrl(url),
      body: jsonEncode(filteredData ?? data),
      headers: await _getHeaders(),
    );
    return response;
  }

  Future<Map<String, String>> _getHeaders() async {
    String _clientId = await secureStorage.read(key: 'clientId') ?? '';
    String _clientSecret = await secureStorage.read(key: 'clientSecret') ?? '';
    debugPrint(
      'Client Id:$_clientId Client Secret:$_clientSecret',
    );
    return {
      'client-id': _clientId,
      'client-secret': _clientSecret,
      'Content-Type': 'application/json; charset=utf-8',
    };
  }

  Uri _getUriUrl(url) {
    Uri uri = Uri.parse(url);
    return uri;
  }

  Map<String, dynamic> _getUpdatedRequestBody(
      Map<String, dynamic> requestBody) {
    if (requestBody.containsKey('isCallHandler')) {
      requestBody.remove('isCallHandler');
    }
    return requestBody;
  }

  bool _getIsCallHandlerStatus(Map<String, dynamic> requestBody) {
    if (requestBody.containsKey('isCallHandler')) {
      return requestBody['isCallHandler'];
    }
    return true;
  }

  void _handleResponseStatus(Response response, bool isCallHandler) {
    if (getResponseTypeFromCode(response.statusCode) ==
        RestResponseType.unauthorized) {
      handler.onInvalidSession();
    } else if (getResponseTypeFromCode(response.statusCode) ==
        RestResponseType.failure) {
      handler.onResponseError(response);
    } else if ((getResponseTypeFromCode(response.statusCode) ==
        RestResponseType.internalServerError)) {
      handler.onServerError();
    } else if ((getResponseTypeFromCode(response.statusCode) ==
            RestResponseType.notFound) ||
        (getResponseTypeFromCode(response.statusCode) ==
            RestResponseType.methodNotAllowed)) {
      handler.onInvalidRequest();
    } else if ((getResponseTypeFromCode(response.statusCode) ==
        RestResponseType.success)) {
      if (response.request?.method != 'GET') {
        if (isCallHandler) {
          handler.onSuccessResponse(response);
        }
      }
    } else if (getResponseTypeFromCode(response.statusCode) ==
        RestResponseType.serviceUnavailable) {
      handler.onServiceUnavailable();
    } else if (getResponseTypeFromCode(response.statusCode) ==
        RestResponseType.gatewayTimeOut) {
      handler.onGateWayTimeOut();
    }
  }
}

abstract class ClickServiceResponseHandler {
  void onInvalidRequest();

  void onUnexpectedContent(Exception exception);

  void onServerError();

  void onInvalidSession();

  void onResponseError(Response response);
  void onSuccessResponse(Response response);
  void onGateWayTimeOut();
  void onServiceUnavailable();
  void onNoInterNetConnection();
}
