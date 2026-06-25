import 'dart:convert';

import 'package:desktop/core/iris/iris_gateway.dart';
import 'package:desktop/core/iris/iris_result.dart';

class Iris {

  static Future<IrisResult<int, Map<String, dynamic>>> classMethod({required String classname, required String method, List<dynamic>? args}) async {
    final gateway = IrisGateway();
    final response = await gateway.execute(classname: classname, method: method, args: args ?? []);
    final mapper = jsonDecode(response.body);
    return IrisResult.response(response.statusCode, mapper);
  }
}
