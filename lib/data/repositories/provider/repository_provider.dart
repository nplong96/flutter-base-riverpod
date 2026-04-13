import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:myapp/data/api/provider/api_provider.dart';
import 'package:myapp/data/repositories/repository.dart';

final repositoryProvider = Provider<ApiRepository>((ref) {
  return ApiRepository(ref.watch(appApiProvider));
});
