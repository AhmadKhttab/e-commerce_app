// ignore_for_file: avoid_print

import 'dart:async';
import 'dart:convert';
import 'package:dartz/dartz.dart';
import 'package:e_commerce_app/core/class/statusrequest.dart';
import 'package:e_commerce_app/core/function/checkinternet.dart';
import 'package:http/http.dart' as http;

class Crud {
  Future<Either<StatusRequest, Map>> postData(String urlLink, Map data) async {
    try {
      if (!await checkInternet()) {
        return Left(StatusRequest.offlineFailure);
      }

      final response = await http
          .post(
            Uri.parse(urlLink),
            body: data,
            headers: {
              'Accept': 'application/json',
              // مهم لبعض السيرفرات
              'Content-Type':
                  'application/x-www-form-urlencoded; charset=UTF-8',
            },
          )
          .timeout(const Duration(seconds: 30));

      final raw = response.body;
      final trimmed = raw.trimLeft(); // trimLeft مهم لو فيه BOM/مسافات

      if (response.statusCode == 200 || response.statusCode == 201) {
        // إذا رجع HTML واضح
        if (trimmed.startsWith('<!DOCTYPE') || trimmed.startsWith('<html')) {
          print('Non-JSON (HTML) from: $urlLink');
          print(
            'BODY (first 300): ${raw.substring(0, raw.length > 300 ? 300 : raw.length)}',
          );
          return Left(StatusRequest.serverFailure);
        }

        // حاول تلتقط أول JSON object/array حتى لو قبله كلام
        final startObj = trimmed.indexOf('{');
        final startArr = trimmed.indexOf('[');
        int start = -1;

        if (startObj == -1)
          start = startArr;
        else if (startArr == -1)
          start = startObj;
        else
          start = startObj < startArr ? startObj : startArr;

        if (start == -1) {
          print('Non-JSON from: $urlLink');
          print(
            'BODY (first 300): ${raw.substring(0, raw.length > 300 ? 300 : raw.length)}',
          );
          return Left(StatusRequest.serverFailure);
        }

        final possibleJson = trimmed.substring(start);

        try {
          final decoded = jsonDecode(possibleJson);

          // أنت عامل return type Map، بس أحيانًا يرجع List
          if (decoded is Map) return Right(decoded);

          // لو رجع List، لفّه داخل Map عشان ما يكسر كودك
          if (decoded is List)
            return Right({"status": "success", "data": decoded});

          // لو رجع رقم/سترينغ
          return Right({"status": "success", "data": decoded});
        } catch (e) {
          print('JSON Decoding Error from: $urlLink => $e');
          print(
            'BODY (first 300): ${raw.substring(0, raw.length > 300 ? 300 : raw.length)}',
          );
          return Left(StatusRequest.serverException);
        }
      } else {
        print(
          'Server responded with status: ${response.statusCode} from: $urlLink',
        );
        print(
          'BODY (first 300): ${raw.substring(0, raw.length > 300 ? 300 : raw.length)}',
        );
        return Left(StatusRequest.serverFailure);
      }
    } on http.ClientException catch (e) {
      print('Network Error: $e');
      return Left(StatusRequest.serverFailure);
    } on TimeoutException catch (e) {
      print('Timeout Error: $e');
      return Left(StatusRequest.serverException);
    } catch (e) {
      print('Unexpected Error: $e');
      return Left(StatusRequest.serverException);
    }
  }
}
