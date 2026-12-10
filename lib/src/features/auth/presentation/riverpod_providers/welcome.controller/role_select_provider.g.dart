// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'role_select_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(RoleSelect)
final roleSelectProvider = RoleSelectProvider._();

final class RoleSelectProvider extends $NotifierProvider<RoleSelect, String> {
  RoleSelectProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'roleSelectProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$roleSelectHash();

  @$internal
  @override
  RoleSelect create() => RoleSelect();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(String value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<String>(value),
    );
  }
}

String _$roleSelectHash() => r'd257935b8a3eeba0bf43b7eb28f4af6c2b6a800f';

abstract class _$RoleSelect extends $Notifier<String> {
  String build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<String, String>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<String, String>,
              String,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
