// dart format width=80

/// GENERATED CODE - DO NOT MODIFY BY HAND
/// *****************************************************
///  FlutterGen
/// *****************************************************

// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: deprecated_member_use,directives_ordering,implicit_dynamic_list_literal,unnecessary_import

import 'package:flutter/widgets.dart';

class $AssetsDataGen {
  const $AssetsDataGen();

  /// File path: assets/data/portfolio.json
  String get portfolio => 'assets/data/portfolio.json';

  /// List of all assets
  List<String> get values => [portfolio];
}

class $AssetsFilesGen {
  const $AssetsFilesGen();

  /// File path: assets/files/Esraa_Gamal_CV.pdf
  String get esraaGamalCV => 'assets/files/Esraa_Gamal_CV.pdf';

  /// List of all assets
  List<String> get values => [esraaGamalCV];
}

class $AssetsImagesGen {
  const $AssetsImagesGen();

  /// File path: assets/images/alfacare_1.jpg
  AssetGenImage get alfacare1 =>
      const AssetGenImage('assets/images/alfacare_1.jpg');

  /// File path: assets/images/alfacare_2.jpg
  AssetGenImage get alfacare2 =>
      const AssetGenImage('assets/images/alfacare_2.jpg');

  /// File path: assets/images/alfacare_3.jpg
  AssetGenImage get alfacare3 =>
      const AssetGenImage('assets/images/alfacare_3.jpg');

  /// File path: assets/images/app_icon.png
  AssetGenImage get appIcon =>
      const AssetGenImage('assets/images/app_icon.png');

  /// File path: assets/images/desktop_eom.png
  AssetGenImage get desktopEom =>
      const AssetGenImage('assets/images/desktop_eom.png');

  /// File path: assets/images/esraa_cutout.png
  AssetGenImage get esraaCutout =>
      const AssetGenImage('assets/images/esraa_cutout.png');

  /// File path: assets/images/hope_1.jpg
  AssetGenImage get hope1 => const AssetGenImage('assets/images/hope_1.jpg');

  /// File path: assets/images/hope_2.jpg
  AssetGenImage get hope2 => const AssetGenImage('assets/images/hope_2.jpg');

  /// File path: assets/images/hope_3.jpg
  AssetGenImage get hope3 => const AssetGenImage('assets/images/hope_3.jpg');

  /// File path: assets/images/inscenco_1.jpg
  AssetGenImage get inscenco1 =>
      const AssetGenImage('assets/images/inscenco_1.jpg');

  /// File path: assets/images/inscenco_2.jpg
  AssetGenImage get inscenco2 =>
      const AssetGenImage('assets/images/inscenco_2.jpg');

  /// File path: assets/images/inscenco_3.jpg
  AssetGenImage get inscenco3 =>
      const AssetGenImage('assets/images/inscenco_3.jpg');

  /// File path: assets/images/mobile-eom.jpeg
  AssetGenImage get mobileEom =>
      const AssetGenImage('assets/images/mobile-eom.jpeg');

  /// File path: assets/images/smartfarmer_1.jpg
  AssetGenImage get smartfarmer1 =>
      const AssetGenImage('assets/images/smartfarmer_1.jpg');

  /// File path: assets/images/smartfarmer_2.jpg
  AssetGenImage get smartfarmer2 =>
      const AssetGenImage('assets/images/smartfarmer_2.jpg');

  /// File path: assets/images/smartfarmer_3.jpg
  AssetGenImage get smartfarmer3 =>
      const AssetGenImage('assets/images/smartfarmer_3.jpg');

  /// File path: assets/images/souq_1.jpg
  AssetGenImage get souq1 => const AssetGenImage('assets/images/souq_1.jpg');

  /// File path: assets/images/souq_2.jpg
  AssetGenImage get souq2 => const AssetGenImage('assets/images/souq_2.jpg');

  /// File path: assets/images/souq_3.jpg
  AssetGenImage get souq3 => const AssetGenImage('assets/images/souq_3.jpg');

  /// File path: assets/images/white-web.png
  AssetGenImage get whiteWeb =>
      const AssetGenImage('assets/images/white-web.png');

  /// List of all assets
  List<AssetGenImage> get values => [
        alfacare1,
        alfacare2,
        alfacare3,
        appIcon,
        desktopEom,
        esraaCutout,
        hope1,
        hope2,
        hope3,
        inscenco1,
        inscenco2,
        inscenco3,
        mobileEom,
        smartfarmer1,
        smartfarmer2,
        smartfarmer3,
        souq1,
        souq2,
        souq3,
        whiteWeb
      ];
}

class $AssetsLangGen {
  const $AssetsLangGen();

  /// File path: assets/lang/ar.json
  String get ar => 'assets/lang/ar.json';

  /// File path: assets/lang/en.json
  String get en => 'assets/lang/en.json';

  /// List of all assets
  List<String> get values => [ar, en];
}

class Assets {
  const Assets._();

  static const $AssetsDataGen data = $AssetsDataGen();
  static const $AssetsFilesGen files = $AssetsFilesGen();
  static const $AssetsImagesGen images = $AssetsImagesGen();
  static const $AssetsLangGen lang = $AssetsLangGen();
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

  ImageProvider provider({
    AssetBundle? bundle,
    String? package,
  }) {
    return AssetImage(
      _assetName,
      bundle: bundle,
      package: package,
    );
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
