import 'dart:io';
import 'package:http/http.dart' as http;

class ResetSessionClient extends http.BaseClient {
  final http.Client _client = http.Client();
  final Map<String, Cookie> _cookies = {};

  @override
  Future<http.StreamedResponse> send(
    http.BaseRequest request,
  ) async {
    if (_cookies.isNotEmpty) {
      request.headers['Cookie'] = _cookies.values
          .map((cookie) => '${cookie.name}=${cookie.value}')
          .join('; ');
    }

    final response = await _client.send(request);

    final setCookie = response.headers['set-cookie'];

    if (setCookie != null) {
      final cookies = setCookie.split(
        RegExp(r',(?=\s*[^;,=\s]+=[^;,]*)'),
      );

      for (final value in cookies) {
        final cookie = Cookie.fromSetCookieValue(value.trim());

        if (cookie.maxAge == 0 ||
            (cookie.expires != null &&
                cookie.expires!.isBefore(DateTime.now()))) {
          _cookies.remove(cookie.name);
        } else {
          _cookies[cookie.name] = cookie;
        }
      }
    }

    return response;
  }

  @override
  void close() {
    _cookies.clear();
    _client.close();
    super.close();
  }
}

http.Client createResetClient() {
  return ResetSessionClient();
}