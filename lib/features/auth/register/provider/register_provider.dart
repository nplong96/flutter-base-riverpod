import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:myapp/features/auth/register/controller/register_controller.dart';
import 'package:myapp/features/auth/register/state/register_state.dart';

final registerProvider =
    NotifierProvider.autoDispose<RegisterController, RegisterState>(
      RegisterController.new,
    );
