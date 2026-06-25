import 'dart:convert';

import 'package:http/http.dart' as http;

class IrisGateway {
  final String _base = "http://localhost:52773/csp/user";
  final String _endpoint = "api/gateway";

  Future<http.Response> execute({required String classname, required String method, List<dynamic>? args}) async {
    final uri = Uri.parse("$_base/$_endpoint");
    final response = await http.post(
      uri,
      body: jsonEncode({"classname": classname, "method": method, "args": args ?? []}),
      headers: {"accept": "application/json"},
    );
    return response;
  }
}
