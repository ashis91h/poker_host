import 'dart:convert';
import 'dart:typed_data';
import '../schema/structs/index.dart';

import 'package:flutter/foundation.dart';

import '/flutter_flow/flutter_flow_util.dart';
import 'api_manager.dart';

export 'api_manager.dart' show ApiCallResponse;

const _kPrivateApiFunctionName = 'ffPrivateApiCall';

class CalculatePlayerNetWinningsCall {
  static Future<ApiCallResponse> call({
    String? gameId = '',
  }) async {
    final ffApiRequestBody = '''
{
  "p_game_id": "${escapeStringForJson(gameId)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Calculate player net winnings',
      apiUrl:
          'https://bxhaytzkkhgbzfhggukr.supabase.co/rest/v1/rpc/calculate_player_net_winnings',
      callType: ApiCallType.POST,
      headers: {
        'apikey':
            'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImJ4aGF5dHpra2hnYnpmaGdndWtyIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjI2NzM2MTgsImV4cCI6MjA3ODI0OTYxOH0.k5JqeFvimaiCYgMNsMSbEf1Sy2tpfNy0nHDbC2rVwTk',
        'Authorization':
            'Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImJ4aGF5dHpra2hnYnpmaGdndWtyIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjI2NzM2MTgsImV4cCI6MjA3ODI0OTYxOH0.k5JqeFvimaiCYgMNsMSbEf1Sy2tpfNy0nHDbC2rVwTk',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class CalculateGameSettlementsCall {
  static Future<ApiCallResponse> call({
    String? gameId = '',
  }) async {
    final ffApiRequestBody = '''
{
  "p_game_id": "${escapeStringForJson(gameId)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Calculate Game settlements',
      apiUrl:
          'https://bxhaytzkkhgbzfhggukr.supabase.co/rest/v1/rpc/calculate_game_settlements',
      callType: ApiCallType.POST,
      headers: {
        'apikey':
            'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImJ4aGF5dHpra2hnYnpmaGdndWtyIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjI2NzM2MTgsImV4cCI6MjA3ODI0OTYxOH0.k5JqeFvimaiCYgMNsMSbEf1Sy2tpfNy0nHDbC2rVwTk',
        'Authorization':
            'Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImJ4aGF5dHpra2hnYnpmaGdndWtyIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjI2NzM2MTgsImV4cCI6MjA3ODI0OTYxOH0.k5JqeFvimaiCYgMNsMSbEf1Sy2tpfNy0nHDbC2rVwTk',
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static List<String>? toPlayerNameJSON(dynamic response) => (getJsonField(
        response,
        r'''$[:].to_player_name''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  static List<int>? amount(dynamic response) => (getJsonField(
        response,
        r'''$[:].amount''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  static List<String>? fromPlayerNameJSON(dynamic response) => (getJsonField(
        response,
        r'''$[:].from_player_name''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
}

class CalculateNetWinningsGuestCall {
  static Future<ApiCallResponse> call({
    String? gameId = '',
  }) async {
    final ffApiRequestBody = '''
{
  "p_game_id": "${escapeStringForJson(gameId)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Calculate net winnings guest',
      apiUrl:
          'https://bxhaytzkkhgbzfhggukr.supabase.co/rest/v1/rpc/calculate_player_net_winnings_guest',
      callType: ApiCallType.POST,
      headers: {
        'apikey':
            'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImJ4aGF5dHpra2hnYnpmaGdndWtyIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjI2NzM2MTgsImV4cCI6MjA3ODI0OTYxOH0.k5JqeFvimaiCYgMNsMSbEf1Sy2tpfNy0nHDbC2rVwTk',
        'Authorization':
            'Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImJ4aGF5dHpra2hnYnpmaGdndWtyIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjI2NzM2MTgsImV4cCI6MjA3ODI0OTYxOH0.k5JqeFvimaiCYgMNsMSbEf1Sy2tpfNy0nHDbC2rVwTk',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class CalculateGuestGameSettlementsCall {
  static Future<ApiCallResponse> call({
    String? gameId = '',
  }) async {
    final ffApiRequestBody = '''
{
  "p_game_id": "${escapeStringForJson(gameId)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Calculate guest game settlements',
      apiUrl:
          'https://bxhaytzkkhgbzfhggukr.supabase.co/rest/v1/rpc/calculate_game_settlements_guest',
      callType: ApiCallType.POST,
      headers: {
        'apikey':
            'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImJ4aGF5dHpra2hnYnpmaGdndWtyIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjI2NzM2MTgsImV4cCI6MjA3ODI0OTYxOH0.k5JqeFvimaiCYgMNsMSbEf1Sy2tpfNy0nHDbC2rVwTk',
        'Authorization':
            'Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImJ4aGF5dHpra2hnYnpmaGdndWtyIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjI2NzM2MTgsImV4cCI6MjA3ODI0OTYxOH0.k5JqeFvimaiCYgMNsMSbEf1Sy2tpfNy0nHDbC2rVwTk',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static List<String>? toPlayerNameJSON(dynamic response) => (getJsonField(
        response,
        r'''$[:].to_player_name''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  static List<int>? totalReceivingJSON(dynamic response) => (getJsonField(
        response,
        r'''$[:].total_receiving''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  static List<int>? amountJSON(dynamic response) => (getJsonField(
        response,
        r'''$[:].settlements[:].amount''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  static List<String>? fromPlayerNameJSON(dynamic response) => (getJsonField(
        response,
        r'''$[:].settlements[:].from_player_name''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  static List? settlementsJSON(dynamic response) => getJsonField(
        response,
        r'''$[:].settlements''',
        true,
      ) as List?;
}

class MigrateUserCall {
  static Future<ApiCallResponse> call({
    String? oldGuestId = '',
  }) async {
    final ffApiRequestBody = '''
{
  "old_guest_id": "${escapeStringForJson(oldGuestId)}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Migrate User',
      apiUrl:
          'https://bxhaytzkkhgbzfhggukr.supabase.co/rest/v1/rpc/migrate_guest_data',
      callType: ApiCallType.POST,
      headers: {
        'apikey':
            'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImJ4aGF5dHpra2hnYnpmaGdndWtyIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjI2NzM2MTgsImV4cCI6MjA3ODI0OTYxOH0.k5JqeFvimaiCYgMNsMSbEf1Sy2tpfNy0nHDbC2rVwTk',
        'Authorization':
            'Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImJ4aGF5dHpra2hnYnpmaGdndWtyIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjI2NzM2MTgsImV4cCI6MjA3ODI0OTYxOH0.k5JqeFvimaiCYgMNsMSbEf1Sy2tpfNy0nHDbC2rVwTk',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class ApiPagingParams {
  int nextPageNumber = 0;
  int numItems = 0;
  dynamic lastResponse;

  ApiPagingParams({
    required this.nextPageNumber,
    required this.numItems,
    required this.lastResponse,
  });

  @override
  String toString() =>
      'PagingParams(nextPageNumber: $nextPageNumber, numItems: $numItems, lastResponse: $lastResponse,)';
}

String _toEncodable(dynamic item) {
  return item;
}

String _serializeList(List? list) {
  list ??= <String>[];
  try {
    return json.encode(list, toEncodable: _toEncodable);
  } catch (_) {
    if (kDebugMode) {
      print("List serialization failed. Returning empty list.");
    }
    return '[]';
  }
}

String _serializeJson(dynamic jsonVar, [bool isList = false]) {
  jsonVar ??= (isList ? [] : {});
  try {
    return json.encode(jsonVar, toEncodable: _toEncodable);
  } catch (_) {
    if (kDebugMode) {
      print("Json serialization failed. Returning empty json.");
    }
    return isList ? '[]' : '{}';
  }
}

String? escapeStringForJson(String? input) {
  if (input == null) {
    return null;
  }
  return input
      .replaceAll('\\', '\\\\')
      .replaceAll('"', '\\"')
      .replaceAll('\n', '\\n')
      .replaceAll('\t', '\\t');
}
