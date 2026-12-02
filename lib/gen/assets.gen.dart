// dart format width=80

/// GENERATED CODE - DO NOT MODIFY BY HAND
/// *****************************************************
///  FlutterGen
/// *****************************************************

// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: deprecated_member_use,directives_ordering,implicit_dynamic_list_literal,unnecessary_import

import 'package:flutter/widgets.dart';

class $AssetsImagesGen {
  const $AssetsImagesGen();

  /// Directory path: assets/images/SVG
  $AssetsImagesSVGGen get svg => const $AssetsImagesSVGGen();

  /// Directory path: assets/images/onboarding
  $AssetsImagesOnboardingGen get onboarding =>
      const $AssetsImagesOnboardingGen();

  /// Directory path: assets/images/png
  $AssetsImagesPngGen get png => const $AssetsImagesPngGen();
}

class $AssetsImagesSVGGen {
  const $AssetsImagesSVGGen();

  /// File path: assets/images/SVG/email.svg
  String get email => 'assets/images/SVG/email.svg';

  /// File path: assets/images/SVG/pass.svg
  String get pass => 'assets/images/SVG/pass.svg';

  /// File path: assets/images/SVG/user.svg
  String get userSvg => 'assets/images/SVG/user.svg';

  /// File path: assets/images/SVG/user.zip
  String get userZip => 'assets/images/SVG/user.zip';

  /// List of all assets
  List<String> get values => [email, pass, userSvg, userZip];
}

class $AssetsImagesOnboardingGen {
  const $AssetsImagesOnboardingGen();

  /// File path: assets/images/onboarding/connect.png
  AssetGenImage get connect =>
      const AssetGenImage('assets/images/onboarding/connect.png');

  /// File path: assets/images/onboarding/connect_dark.png
  AssetGenImage get connectDark =>
      const AssetGenImage('assets/images/onboarding/connect_dark.png');

  /// File path: assets/images/onboarding/connect_light.png
  AssetGenImage get connectLight =>
      const AssetGenImage('assets/images/onboarding/connect_light.png');

  /// File path: assets/images/onboarding/discover.png
  AssetGenImage get discover =>
      const AssetGenImage('assets/images/onboarding/discover.png');

  /// File path: assets/images/onboarding/discover_dark.png
  AssetGenImage get discoverDark =>
      const AssetGenImage('assets/images/onboarding/discover_dark.png');

  /// File path: assets/images/onboarding/discover_light.png
  AssetGenImage get discoverLight =>
      const AssetGenImage('assets/images/onboarding/discover_light.png');

  /// File path: assets/images/onboarding/personalize.png
  AssetGenImage get personalize =>
      const AssetGenImage('assets/images/onboarding/personalize.png');

  /// File path: assets/images/onboarding/personalize_dark.png
  AssetGenImage get personalizeDark =>
      const AssetGenImage('assets/images/onboarding/personalize_dark.png');

  /// File path: assets/images/onboarding/personalize_light.png
  AssetGenImage get personalizeLight =>
      const AssetGenImage('assets/images/onboarding/personalize_light.png');

  /// File path: assets/images/onboarding/planning.png
  AssetGenImage get planning =>
      const AssetGenImage('assets/images/onboarding/planning.png');

  /// File path: assets/images/onboarding/planning_dark.png
  AssetGenImage get planningDark =>
      const AssetGenImage('assets/images/onboarding/planning_dark.png');

  /// File path: assets/images/onboarding/planning_light.png
  AssetGenImage get planningLight =>
      const AssetGenImage('assets/images/onboarding/planning_light.png');

  /// List of all assets
  List<AssetGenImage> get values => [
    connect,
    connectDark,
    connectLight,
    discover,
    discoverDark,
    discoverLight,
    personalize,
    personalizeDark,
    personalizeLight,
    planning,
    planningDark,
    planningLight,
  ];
}

class $AssetsImagesPngGen {
  const $AssetsImagesPngGen();

  /// File path: assets/images/png/Evently.png
  AssetGenImage get evently =>
      const AssetGenImage('assets/images/png/Evently.png');

  /// File path: assets/images/png/google.png
  AssetGenImage get google =>
      const AssetGenImage('assets/images/png/google.png');

  /// File path: assets/images/png/splash.png
  AssetGenImage get splash =>
      const AssetGenImage('assets/images/png/splash.png');

  /// List of all assets
  List<AssetGenImage> get values => [evently, google, splash];
}

abstract final class Assets {
  static const $AssetsImagesGen images = $AssetsImagesGen();
}

class AssetGenImage {
  const AssetGenImage(
    this._assetName, {
    this.size,
    this.flavors = const {},
    this.animation,
  });

  final String _assetName;

  final Size? size;
  final Set<String> flavors;
  final AssetGenImageAnimation? animation;

  Image image({
    Key? key,
    AssetBundle? bundle,
    ImageFrameBuilder? frameBuilder,
    ImageErrorWidgetBuilder? errorBuilder,
    String? semanticLabel,
    bool excludeFromSemantics = false,
    double? scale,
    double? width,
    double? height,
    Color? color,
    Animation<double>? opacity,
    BlendMode? colorBlendMode,
    BoxFit? fit,
    AlignmentGeometry alignment = Alignment.center,
    ImageRepeat repeat = ImageRepeat.noRepeat,
    Rect? centerSlice,
    bool matchTextDirection = false,
    bool gaplessPlayback = true,
    bool isAntiAlias = false,
    String? package,
    FilterQuality filterQuality = FilterQuality.medium,
    int? cacheWidth,
    int? cacheHeight,
  }) {
    return Image.asset(
      _assetName,
      key: key,
      bundle: bundle,
      frameBuilder: frameBuilder,
      errorBuilder: errorBuilder,
      semanticLabel: semanticLabel,
      excludeFromSemantics: excludeFromSemantics,
      scale: scale,
      width: width,
      height: height,
      color: color,
      opacity: opacity,
      colorBlendMode: colorBlendMode,
      fit: fit,
      alignment: alignment,
      repeat: repeat,
      centerSlice: centerSlice,
      matchTextDirection: matchTextDirection,
      gaplessPlayback: gaplessPlayback,
      isAntiAlias: isAntiAlias,
      package: package,
      filterQuality: filterQuality,
      cacheWidth: cacheWidth,
      cacheHeight: cacheHeight,
    );
  }

  ImageProvider provider({AssetBundle? bundle, String? package}) {
    return AssetImage(_assetName, bundle: bundle, package: package);
  }

  String get path => _assetName;

  String get keyName => _assetName;
}

class AssetGenImageAnimation {
  const AssetGenImageAnimation({
    required this.isAnimation,
    required this.duration,
    required this.frames,
  });

  final bool isAnimation;
  final Duration duration;
  final int frames;
}
