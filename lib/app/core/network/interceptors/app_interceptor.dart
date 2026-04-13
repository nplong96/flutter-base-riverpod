import 'package:dio/dio.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:myapp/app/core/enums/enums.dart';
import 'package:myapp/app/core/network/provider/network_provider.dart';
import 'package:myapp/app/core/prefs/app_prefs.dart';
import 'package:myapp/app/core/utils/error_utils.dart';
import 'package:myapp/app/widgets/loading_overlay/providers/loading_provider.dart';
import 'package:myapp/app/widgets/toast_overlay/provider/toast_overlay_provider.dart';
import 'package:myapp/data/logs/app_logger_provider.dart';
import 'package:myapp/data/models/toast/toast_overlay_model.dart';

class AppInterceptor extends Interceptor {
  final Ref ref;

  AppInterceptor(this.ref);

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final logger = ref.read(appLoggerProvider);
    final prefs = ref.read(appPrefsProvider);

    final token = prefs.token;
    if (token != null) {
      options.headers['Authorization'] = 'Bearer $token';
    }

    logger.i(
      '➡️ REQUEST\n'
      'URL: ${options.uri}\n'
      'METHOD: ${options.method}\n'
      'HEADERS: ${options.headers}\n'
      'DATA: ${options.data}',
    );

    ref.read(globalLoadingProvider.notifier).state = true;

    super.onRequest(options, handler);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    final logger = ref.read(appLoggerProvider);

    logger.i(
      '⬅️ RESPONSE\n'
      'STATUS: ${response.statusCode}\n'
      'DATA: ${response.data}',
    );

    ref.read(globalLoadingProvider.notifier).state = false;

    super.onResponse(response, handler);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    final logger = ref.read(appLoggerProvider);

    logger.e(
      '⛔ ERROR\n'
      'TYPE: ${err.type}\n'
      'MESSAGE: ${err.message}\n'
      'URL: ${err.requestOptions.uri}\n'
      'DATA: ${err.response?.data}',
    );

    ref.read(globalLoadingProvider.notifier).state = false;

    ref
        .read(toastOverlayProvider.notifier)
        .show(
          ToastOverlayModel(
            message: getApiErrorMessage(err),
            status: EToastType.error,
          ),
        );

    super.onError(err, handler);
  }
}

class NetworkInterceptor extends Interceptor {
  final Ref ref;

  NetworkInterceptor(this.ref);

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final status = ref.read(networkProvider);

    if (status == NetworkStatus.offline) {
      return handler.reject(
        DioException(
          requestOptions: options,
          type: DioExceptionType.connectionError,
          error: 'インターネットに接続できません。通信環境をご確認ください。',
        ),
        true,
      );
    }

    handler.next(options);
  }
}
