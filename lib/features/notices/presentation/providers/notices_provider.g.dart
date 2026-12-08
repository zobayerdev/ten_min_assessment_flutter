// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notices_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$noticeRepositoryHash() => r'8fe9d1f2e325e3e5dc6921aee987e49875436a2a';

/// Overridden in main.dart so presentation never imports data layer.
///
/// Copied from [noticeRepository].
@ProviderFor(noticeRepository)
final noticeRepositoryProvider = Provider<NoticeRepository>.internal(
  noticeRepository,
  name: r'noticeRepositoryProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$noticeRepositoryHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef NoticeRepositoryRef = ProviderRef<NoticeRepository>;
String _$noticesControllerHash() => r'e195eedb0683b436e3573687c37dd261fb52b55e';

/// See also [NoticesController].
@ProviderFor(NoticesController)
final noticesControllerProvider = AutoDisposeAsyncNotifierProvider<
    NoticesController, NoticesViewState>.internal(
  NoticesController.new,
  name: r'noticesControllerProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$noticesControllerHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$NoticesController = AutoDisposeAsyncNotifier<NoticesViewState>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
