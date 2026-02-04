import 'package:dio/dio.dart';
import 'package:smart_quiz/services/app_notifier_service.dart';

class ApiException {
  static void getMessage(
    Object error, [
    bool showMessage = true,
  ]) {
    String errorDescription = "";

    if (error is Exception) {
      try {
        if (error is DioException) {
          switch (error.type) {
            case DioExceptionType.cancel:
              errorDescription = "Request to API server was cancelled";
              break;

            case DioExceptionType.connectionTimeout:
              errorDescription = "Connection timeout with API server";
              break;

            case DioExceptionType.connectionError:
              errorDescription = "Internet not available";
              break;

            case DioExceptionType.unknown:
              errorDescription =
                  "Connection to API server failed";
              break;

            case DioExceptionType.receiveTimeout:
              errorDescription =
                  "Receive timeout in connection with API server";
              break;

            case DioExceptionType.badCertificate:
              errorDescription = "Invalid certificate";
              break;

            case DioExceptionType.badResponse:
              switch (error.response?.statusCode) {
                case 404:
                case 401:
                case 500:
                case 503:
                case 403:
                case 409:
                case 400:
                  final data = error.response?.data;
                  if (data is Map && data.containsKey("error")) {
                    errorDescription = data["error"].toString();
                  } else {
                    errorDescription = "Something went wrong";
                  }
                  break;

                default:
                  errorDescription =
                      "Failed to load data - status code: ${error.response?.statusCode}";
              }
              break;

            case DioExceptionType.sendTimeout:
              errorDescription = "Send timeout with server";
              break;
          }
        } else {
          errorDescription = "Unexpected error occurred";
        }
      } on FormatException catch (e) {
        errorDescription = e.toString();
      }
    } else {
      errorDescription = "Error is not a subtype of Exception";
    }

    Future.delayed(Duration.zero, () {
      if (showMessage) {
        AppNotifier.showOverlayToast(
          title: errorDescription,
        );
      }
    });
  }
}
