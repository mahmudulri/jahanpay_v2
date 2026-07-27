import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:http/http.dart' as http;

import '../../utils/api_endpoints.dart';

class AddCurrencyController extends GetxController {
  final GetStorage box = GetStorage();

  final RxBool isLoading = false.obs;
  final RxString errorMessage = ''.obs;

  Future<bool> addCurrency({
    required String name,
    required String code,
    required String symbol,
    required String exchangeRatePerUsd,
  }) async {
    try {
      errorMessage.value = '';

      if (name.trim().isEmpty) {
        errorMessage.value = 'Currency name is required.';
        return false;
      }

      if (code.trim().isEmpty) {
        errorMessage.value = 'Currency code is required.';
        return false;
      }

      if (symbol.trim().isEmpty) {
        errorMessage.value = 'Currency symbol is required.';
        return false;
      }

      final double? parsedExchangeRate = double.tryParse(
        exchangeRatePerUsd.trim(),
      );

      if (parsedExchangeRate == null || parsedExchangeRate <= 0) {
        errorMessage.value = 'Enter a valid exchange rate.';
        return false;
      }

      isLoading.value = true;

      final String? token = box.read('userToken');

      final url = Uri.parse(ApiEndPoints.baseUrl + "accounting/currencies");

      final Map<String, dynamic> requestBody = {
        'name': name.trim(),
        'code': code.trim().toUpperCase(),
        'symbol': symbol.trim(),
        'ignore_digits_count': '2',
        'exchange_rate_per_usd': parsedExchangeRate.toString(),
      };

      debugPrint('Add currency URL: $url');
      debugPrint('Add currency body: ${jsonEncode(requestBody)}');

      final http.Response response = await http.post(
        url,
        headers: {
          'Accept': 'application/json',
          'Content-Type': 'application/json',
          if (token != null && token.isNotEmpty)
            'Authorization': 'Bearer $token',
        },
        body: jsonEncode(requestBody),
      );

      debugPrint('Add currency status: ${response.statusCode}');
      debugPrint('Add currency response: ${response.body}');

      final dynamic decodedBody = response.body.isNotEmpty
          ? jsonDecode(response.body)
          : null;

      if (response.statusCode == 200 || response.statusCode == 201) {
        Fluttertoast.showToast(
          msg: decodedBody is Map
              ? decodedBody['message']?.toString() ??
                    'Currency added successfully.'
              : 'Currency added successfully.',
        );

        return true;
      }

      errorMessage.value = _extractErrorMessage(decodedBody);

      return false;
    } catch (e, stackTrace) {
      debugPrint('Add currency error: $e');
      debugPrintStack(stackTrace: stackTrace);

      errorMessage.value = 'Unable to add currency. Please try again.';

      return false;
    } finally {
      isLoading.value = false;
    }
  }

  String _extractErrorMessage(dynamic body) {
    if (body is! Map) {
      return 'Unable to add currency.';
    }

    final dynamic errors = body['errors'];

    if (errors is Map) {
      for (final dynamic value in errors.values) {
        if (value is List && value.isNotEmpty) {
          return value.first.toString();
        }

        if (value != null) {
          return value.toString();
        }
      }
    }

    return body['message']?.toString() ?? 'Unable to add currency.';
  }
}
