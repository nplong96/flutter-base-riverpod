import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:myapp/data/api/app_api.dart';
import 'package:myapp/app/core/network/provider/dio_provider.dart';

final appApiProvider = Provider<AppApi>((ref) {
  final dio = ref.watch(dioProvider);
  return AppApi(dio);
});
