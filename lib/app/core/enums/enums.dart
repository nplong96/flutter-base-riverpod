enum EToastType {
  success,
  warning,
  error;

  bool get isSuccess => this == EToastType.success;
  bool get isWarning => this == EToastType.warning;
}

enum NetworkStatus {
  online,
  offline,
  unknown;

  bool get isDisConnection => this == NetworkStatus.offline;
}
