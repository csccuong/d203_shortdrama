import 'package:flutter/material.dart';

/// Centralized Color Palette & Gradients for D203 All Series Drama.
class AppColors {
  AppColors._();

  // ===========================================================================
  // 1. BACKGROUNDS & SURFACES
  // ===========================================================================
  static const Color black = Colors.black;
  static const Color transparent = Colors.transparent;
  static const Color background = Color(0xFF0A0A0A);
  static const Color scaffoldDark = Color(0xFF0A0A0A);
  static const Color surface = Color(0xFF141414);
  static const Color surfaceCard = Color(0xFF141414);
  static const Color surfaceLockedCard = Color(0xFF141414);
  static const Color surfacePopularPack = Color(0xFF1F1F1F);
  static const Color secondaryBackground = Color(0xFF1F1F1F);
  static const Color surfaceBannerFallback = Color(0xFF141414);
  static const Color surfaceSheet = Color(0xFF141414);
  static const Color searchBarBg = Color(0xFF141414);
  static const Color bottomBarBg = Color(0xFF141414);
  static const Color profileTileBg = Color(0xFF141414);
  static const Color adLoadingBg = Color(0xFF0A0A0A);
  static const Color languageLoadingScrim = Color(0xCC0A0A0A);
  static const Color languageCardBg = Color(0xFF141414);
  static const Color languageCardBorder = Color(0xFF2E2E2E);
  static const Color languageRadioUnselected = Color(0xFF9E9E9E);
  static const Color languageGroupCircleBg = Color(0xFF1F1F1F);
  static const Color languageBubbleBlue = Color(0xFF2878FF);
  static const Color languageBubbleDarkText = Color(0xFF0A0A0A);
  static const Color languageTreeLine = Color(0xFF9E9E9E);
  static const Color languageHandFill = Color(0xFFFFFFFF);
  static const Color languageHandStroke = Color(0xFF0A0A0A);
  static const Color languageHandRipple = Color(0x52FFC166);
  static const Color onboardDotInactive = Color(0xFF1F1F1F);
  static const Color splashGlassBase = Color(0x8C141414);
  static const Color splashGlassRim = Color(0x47FFC166);
  static const Color splashGlassInnerSheenFill = Color(0x26FFC166);
  static const Color splashGlassDropShadow = Color(0xB8000000);
  static const Color splashCrimsonGlowShadow = Color(0x6BFF6B00);
  static const Color splashRubyTriangleGlow = Color(0x8FFF6B00);
  static const Color splashRubyCoralTop = Color(0xFFFFC166);
  static const Color splashRubyMid = Color(0xFFFF8A00);
  static const Color splashRubyDeep = Color(0xFFFF6B00);
  static const Color splashRubyRimLight = Color(0x99FFC166);
  static const Color splashRubyUpperFacet = Color(0x42FFC166);
  static const Color splashProgressTrack = Color(0x2BFFFFFF);
  static const Color splashSparkCore = Color(0xFFFFC166);
  static const Color splashSparkMidGlow = Color(0xFFFF8A00);
  static const Color splashSparkOuterGlow = Color(0xCCFF6B00);
  static const Color splashPosterTileBorder = Color(0x332E2E2E);
  static const Color floatingAdCardBg = Color(0xFF141414);
  static const Color floatingAdCardBorder = Color(0xFF2E2E2E);
  static const Color floatingAdCloseBg = Color(0x8A0A0A0A);
  static const Color floatingAdDragHandle = Color(0xFF2E2E2E);
  static const Color floatingAdShadow = Color(0x9E000000);
  static const Color floatingAdHeadlineDark = Color(0xFFFFFFFF);
  static const Color floatingAdPreviewMediaBg = Color(0xFF1F1F1F);
  static const Color floatingAdDivider = Color(0xFF2E2E2E);

  // ===========================================================================
  // 2. BRAND & ACCENT COLORS
  // ===========================================================================
  static const Color primary = Color(0xFFFF6B00);
  static const Color primaryBright = Color(0xFFFF8A00);
  static const Color primaryLight = Color(0xFFFFC166);
  static const Color primaryDark = Color(0xFFCC5500);
  static const Color onPrimary = Color(0xFF0A0A0A);
  static const Color gradientRedStart = Color(0xFFFF8A00);
  static const Color gradientRedEnd = Color(0xFFFF6B00);
  static const Color secondaryOrange = Color(0xFFFF8A00);
  static const Color gold = Color(0xFFFF6B00);
  static const Color cyan = Color(0xFFFFC166);
  static const Color success = Color(0xFF00E676);
  static const Color error = Colors.redAccent;

  // ===========================================================================
  // 3. TEXT & ICON COLORS
  // ===========================================================================
  static const Color textPrimary = Color(0xFFFFFFFF);
  static const Color textWhite70 = Colors.white70;
  static const Color textWhite60 = Colors.white60;
  static const Color textWhite54 = Colors.white54;
  static const Color textWhite38 = Colors.white38;
  static const Color textWhite24 = Colors.white24;
  static const Color textSecondary = Color(0xFF9E9E9E);
  static const Color textMuted = Color(0xFF9E9E9E);
  static const Color textHint = Color(0xFF9E9E9E);
  static const Color navInactive = Color(0xFF9E9E9E);
  static const Color profileIdText = Color(0xFF9E9E9E);
  static const Color profileChevron = Color(0xFF9E9E9E);
  static const Color vipGoldTextDark = Color(0xFF0A0A0A);
  static const Color vipGoldSubtextDark = Color(0xFF1F1F1F);
  static const Color vipActivateBtnBg = Color(0xFF1F1F1F);
  static const Color vipActivateBtnText = Color(0xFFFFC166);
  static const Color rewardHeroRedTitle = Color(0xFFFF8A00);
  static const Color rewardPlanCardBg = Color(0xFF141414);
  static const Color rewardPlanRadioInactive = Color(0xFF9E9E9E);
  static const Color rewardPriceYellow = Color(0xFFFF8A00);

  // ===========================================================================
  // 4. BORDERS, OVERLAYS & DIVIDERS
  // ===========================================================================
  static const Color borderSubtle = Color(0xFF2E2E2E);
  static const Color borderLight = Color(0xFF2E2E2E);
  static const Color borderMedium = Color(0x66FF6B00);
  static const Color divider = Color(0xFF2E2E2E);
  static const Color glassFill = Color(0xFF1F1F1F);
  static const Color playerGlassCircle = Color(0x4D1F1F1F);
  static const Color playerGlassButton = Color(0x801F1F1F);
  static const Color playerProgressPlayed = Color(0xFFFF8A00);
  static const Color playerProgressTrack = Color(0x4D2E2E2E);
  static const Color overlayMedium = Color(0x8C0A0A0A);
  static const Color overlayDark = Color(0xA60A0A0A);
  static const Color overlayHeavy = Color(0xD10A0A0A);

  // ===========================================================================
  // 5. GRADIENTS
  // ===========================================================================
  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [gradientRedStart, gradientRedEnd],
  );

  static const LinearGradient badgePrimaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [gradientRedStart, gradientRedEnd],
  );

  static const LinearGradient exploreCtaGradient = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [gradientRedStart, gradientRedEnd],
  );

  static const RadialGradient emptyArtworkMaskGradient = RadialGradient(
    radius: 0.52,
    stops: [0.0, 0.78, 1.0],
    colors: [
      Colors.white,
      Colors.white,
      Colors.transparent,
    ],
  );

  static const LinearGradient brandIconGradient = LinearGradient(
    colors: [primaryLight, primary],
  );

  static const LinearGradient vipCardGradient = LinearGradient(
    colors: [Color(0xFF1F1F1F), Color(0xFF141414)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient profileAvatarGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      Color(0xFF2E2E2E),
      Color(0xFF9E9E9E),
    ],
  );

  static const LinearGradient profileVipGoldGradient = LinearGradient(
    begin: Alignment(-0.85, 0.95),
    end: Alignment(0.75, -0.95),
    stops: [0.0, 0.42, 0.78, 1.0],
    colors: [
      Color(0xFFFF6B00),
      Color(0xFFFF8A00),
      Color(0xFFFFC166),
      Color(0xFFFF6B00),
    ],
  );

  static const LinearGradient vipPlanHighlightGradient = LinearGradient(
    colors: [Color(0xFF1F1F1F), Color(0xFF141414)],
  );

  static const LinearGradient rewardFeatureIconBoxGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFF1F1F1F),
      Color(0xFF141414),
    ],
  );

  /// Selected VIP package soft symmetric emerald glow overlaid on [rewardPlanCardBg] (#141414).
  static const RadialGradient rewardSelectedPlanGradient = RadialGradient(
    center: Alignment(0.0, -0.15),
    radius: 1.05,
    stops: [0.0, 0.45, 0.80, 1.0],
    colors: [
      Color(0x0AFF6B00),
      Color(0x1CFF6B00),
      Color(0x33FF6B00),
      Color(0x47FF6B00),
    ],
  );

  /// Selected VIP package 1px inner linear gradient border (#FFC166 -> #FF6B00).
  static const LinearGradient rewardSelectedPlanBorderGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    stops: [0.0, 0.5, 1.0],
    colors: [
      Color(0xFFFFC166),
      Color(0xCCFF8A00),
      Color(0xCCFF6B00),
    ],
  );

  static const LinearGradient vipPosterBadgeGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFFFFC166),
      Color(0xFFFF6B00),
    ],
  );

  static const LinearGradient rewardHeroLeftScrim = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    stops: [0.0, 0.28, 0.62, 1.0],
    colors: [
      Color(0xFF0A0A0A),
      Color(0xEB0A0A0A),
      Color(0x590A0A0A),
      Colors.transparent,
    ],
  );

  static const LinearGradient rewardHeroBottomScrim = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    stops: [0.0, 0.45, 0.82, 1.0],
    colors: [
      Color(0x550A0A0A),
      Colors.transparent,
      Color(0xCC0A0A0A),
      Color(0xFF0A0A0A),
    ],
  );

  static const LinearGradient walletBannerGradient = LinearGradient(
    colors: [Color(0xFF1F1F1F), Color(0xFF141414)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static LinearGradient heroBannerGradient = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    stops: const [0.0, 0.48, 0.78, 1.0],
    colors: [
      const Color(0xFF0A0A0A).withValues(alpha: 0.96),
      const Color(0xFF141414).withValues(alpha: 0.82),
      const Color(0xFF1F1F1F).withValues(alpha: 0.35),
      Colors.transparent,
    ],
  );

  static LinearGradient posterBottomGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    stops: const [0.6, 1.0],
    colors: [
      Colors.transparent,
      Colors.black.withValues(alpha: 0.35),
    ],
  );

  static LinearGradient bottomScrimGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      Colors.transparent,
      const Color(0xFF0A0A0A).withValues(alpha: 0.88),
    ],
  );

  static LinearGradient topHeaderScrimGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      const Color(0xFF0A0A0A).withValues(alpha: 0.62),
      Colors.transparent,
    ],
  );

  static const LinearGradient languageTileBgGradient = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [
      Color(0xFF141414),
      Color(0xFF141414),
    ],
  );

  static const LinearGradient languageTileSelectedGradient = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [
      Color(0xFF1F1F1F),
      Color(0xFF141414),
    ],
  );

  static const LinearGradient splashBackdropGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    stops: [0.0, 0.45, 1.0],
    colors: [
      Color(0x990A0A0A),
      Color(0xD90A0A0A),
      Color(0xFF0A0A0A),
    ],
  );

  static const LinearGradient splashPosterFallbackGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFF1F1F1F),
      Color(0xFF141414),
    ],
  );

  static const LinearGradient splashPosterWallVignette = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    stops: [0.0, 0.26, 0.54, 0.80, 1.0],
    colors: [
      Color(0xE00A0A0A),
      Color(0x940A0A0A),
      Color(0x8F0A0A0A),
      Color(0xD60A0A0A),
      Color(0xFA0A0A0A),
    ],
  );

  static const RadialGradient splashPosterSideVignette = RadialGradient(
    center: Alignment(0.0, -0.06),
    radius: 0.95,
    stops: [0.0, 0.62, 1.0],
    colors: [
      Colors.transparent,
      Color(0x380A0A0A),
      Color(0xB80A0A0A),
    ],
  );

  static const RadialGradient splashCrimsonCenterGlow = RadialGradient(
    center: Alignment(0.06, -0.08),
    radius: 0.56,
    stops: [0.0, 0.36, 0.72, 1.0],
    colors: [
      Color(0x6BFF6B00),
      Color(0x38FF8A00),
      Color(0x14FF6B00),
      Colors.transparent,
    ],
  );

  static const LinearGradient splashGlassSurfaceGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    stops: [0.0, 0.48, 1.0],
    colors: [
      Color(0x3DFFC166),
      Color(0x1AFFFFFF),
      Color(0x14FF6B00),
    ],
  );

  static const LinearGradient splashShimmerBandGradient = LinearGradient(
    begin: Alignment(-1.0, -0.45),
    end: Alignment(1.0, 0.45),
    stops: [0.0, 0.38, 0.50, 0.62, 1.0],
    colors: [
      Colors.transparent,
      Color(0x08FFC166),
      Color(0x47FFC166),
      Color(0x08FFC166),
      Colors.transparent,
    ],
  );

  static const LinearGradient onboardImageBottomGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    stops: [0.0, 0.58, 1.0],
    colors: [
      Colors.transparent,
      Color(0x660A0A0A),
      Color(0xFF0A0A0A),
    ],
  );
}
