import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'role_select_provider.g.dart';

@riverpod
class RoleSelect extends _$RoleSelect {
  @override
  String build() {
    return 'student';
  }

  void updateRole(String targetId) {
    state = targetId;
  }
}
