import 'dart:io';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:dio/io.dart';

/// A Dio [HttpClientAdapter] that tries the default networking stack first,
/// then falls back to an IPv4-only connection strategy on network errors.
///
/// This avoids CDN/proxy edge-cases where forcing IPv4 can produce unexpected
/// `HTTP 400` responses for certain downloads, while still providing a recovery
/// path for networks where IPv6 is unreliable.
class FallbackHttpClientAdapter implements HttpClientAdapter {
  FallbackHttpClientAdapter({
    HttpClientAdapter? primary,
    HttpClientAdapter? ipv4Fallback,
  }) : _primary = primary ?? IOHttpClientAdapter(),
       _ipv4Fallback =
           ipv4Fallback ??
           IOHttpClientAdapter(
             createHttpClient: () {
               final client = HttpClient();
               client.autoUncompress = true;
               client.connectionFactory =
                   (Uri uri, String? proxyHost, int? proxyPort) async {
                     final addresses = await InternetAddress.lookup(
                       uri.host,
                       type: InternetAddressType.IPv4,
                     );
                     final address = addresses.first;
                     final port = uri.port != 0
                         ? uri.port
                         : (uri.scheme == 'https' ? 443 : 80);
                     return Socket.startConnect(address, port);
                   };
               return client;
             },
           );

  final HttpClientAdapter _primary;
  final HttpClientAdapter _ipv4Fallback;

  @override
  void close({bool force = false}) {
    _primary.close(force: force);
    _ipv4Fallback.close(force: force);
  }

  bool _shouldRetryWithIpv4(RequestOptions options, DioException error) {
    // Retrying non-idempotent requests could be dangerous.
    final method = options.method.toUpperCase();
    final bool isIdempotent = method == 'GET' || method == 'HEAD';
    if (!isIdempotent) return false;

    // Can't retry if we might have already consumed the request body stream.
    if (options.data != null) return false;

    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.connectionError:
        return true;
      case DioExceptionType.badResponse:
      case DioExceptionType.badCertificate:
      case DioExceptionType.cancel:
      case DioExceptionType.unknown:
        return false;
    }
  }

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    try {
      return await _primary.fetch(options, requestStream, cancelFuture);
    } on DioException catch (e) {
      if (_shouldRetryWithIpv4(options, e) && requestStream == null) {
        return _ipv4Fallback.fetch(options, requestStream, cancelFuture);
      }
      rethrow;
    }
  }
}
