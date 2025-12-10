//
//  QuartzPaletteVault.swift
//  TetrisMah
//
//  Design System - Colors, Fonts, Layout Constants
//

import UIKit

// MARK: - Color Palette
struct QuartzPaletteVault {
    // Primary Theme Colors
    static let obsidianBackdrop = UIColor(red: 0.08, green: 0.09, blue: 0.12, alpha: 1.0)
    static let vermilionShadowLayer = UIColor(red: 0.12, green: 0.13, blue: 0.18, alpha: 1.0)
    static let chrysanthemumSurface = UIColor(red: 0.16, green: 0.17, blue: 0.22, alpha: 1.0)

    // Accent Colors for Suits
    static let jadeDotsTint = UIColor(red: 0.20, green: 0.72, blue: 0.68, alpha: 1.0)
    static let rubyWanTint = UIColor(red: 0.91, green: 0.35, blue: 0.38, alpha: 1.0)
    static let emeraldBambooTint = UIColor(red: 0.46, green: 0.78, blue: 0.35, alpha: 1.0)

    // UI Accent Colors
    static let lotusGoldenShimmer = UIColor(red: 1.0, green: 0.84, blue: 0.35, alpha: 1.0)
    static let porphyryPurpleGlow = UIColor(red: 0.65, green: 0.45, blue: 0.95, alpha: 1.0)
    static let azuriteSkyBlue = UIColor(red: 0.35, green: 0.65, blue: 0.95, alpha: 1.0)
    static let carnelianOrange = UIColor(red: 1.0, green: 0.55, blue: 0.25, alpha: 1.0)

    // Text Colors
    static let alabasterPrimaryText = UIColor(red: 0.95, green: 0.95, blue: 0.97, alpha: 1.0)
    static let pearlSecondaryText = UIColor(red: 0.70, green: 0.72, blue: 0.78, alpha: 1.0)
    static let quartzTertiaryText = UIColor(red: 0.50, green: 0.52, blue: 0.58, alpha: 1.0)

    // Gradient Colors
    static let zephyrGradientStart = UIColor(red: 0.91, green: 0.35, blue: 0.38, alpha: 1.0)
    static let zephyrGradientEnd = UIColor(red: 1.0, green: 0.55, blue: 0.25, alpha: 1.0)

    static let nephriteSuitGradientStart = UIColor(red: 0.20, green: 0.72, blue: 0.68, alpha: 1.0)
    static let nephriteSuitGradientEnd = UIColor(red: 0.35, green: 0.85, blue: 0.75, alpha: 1.0)

    static let amethystNumericGradientStart = UIColor(red: 0.65, green: 0.45, blue: 0.95, alpha: 1.0)
    static let amethystNumericGradientEnd = UIColor(red: 0.85, green: 0.55, blue: 0.95, alpha: 1.0)

    // Leaderboard Podium Colors
    static let goldMedalShine = UIColor(red: 1.0, green: 0.84, blue: 0.35, alpha: 1.0)
    static let silverMedalGleam = UIColor(red: 0.78, green: 0.78, blue: 0.82, alpha: 1.0)
    static let bronzeMedalLuster = UIColor(red: 0.80, green: 0.55, blue: 0.35, alpha: 1.0)
}

// MARK: - Typography System
struct CalligraphyAtelier {
    static func zephyrTitleFont(magnitude: CGFloat) -> UIFont {
        return UIFont.systemFont(ofSize: magnitude, weight: .heavy)
    }

    static func chrysanthemumHeadlineFont(magnitude: CGFloat) -> UIFont {
        return UIFont.systemFont(ofSize: magnitude, weight: .bold)
    }

    static func lotusBodyFont(magnitude: CGFloat) -> UIFont {
        return UIFont.systemFont(ofSize: magnitude, weight: .medium)
    }

    static func pearlCaptionFont(magnitude: CGFloat) -> UIFont {
        return UIFont.systemFont(ofSize: magnitude, weight: .regular)
    }

    static func obsidianScoreFont(magnitude: CGFloat) -> UIFont {
        if let customFont = UIFont(name: "Menlo-Bold", size: magnitude) {
            return customFont
        }
        return UIFont.monospacedSystemFont(ofSize: magnitude, weight: .bold)
    }
}

// MARK: - Layout Measurements
struct CeladonLayoutMetrics {
    // Screen Adaptive Calculations
    static var porcelainScreenWidth: CGFloat {
        return min(UIScreen.main.bounds.width, 414)
    }

    static var obsidianScreenHeight: CGFloat {
        return UIScreen.main.bounds.height
    }

    // Spacing Constants
    static let quartzMinimumMargin: CGFloat = 12
    static let nephritePaddingSmall: CGFloat = 8
    static let jadePaddingMedium: CGFloat = 16
    static let vermilionPaddingLarge: CGFloat = 24
    static let chrysanthemumPaddingXL: CGFloat = 32

    // Corner Radii
    static let pearlCornerRadiusSmall: CGFloat = 8
    static let lotusCornerRadiusMedium: CGFloat = 12
    static let azuriteCornerRadiusLarge: CGFloat = 16
    static let amethystCornerRadiusXL: CGFloat = 24
    static let carnelianCornerRadiusRound: CGFloat = 32

    // Button Dimensions
    static let obsidianButtonHeight: CGFloat = 56
    static let zephyrSmallButtonHeight: CGFloat = 44
    static let porcelainIconButtonSize: CGFloat = 48

    // Tile Dimensions - calculated based on available screen height
    static var mahjongTileHeight: CGFloat {
        // Calculate available height for game board
        // Screen height - header(safeTop + 60) - preview(110) - margins - bottom safe area
        let headerHeight: CGFloat = topSafeAreaInset + 60
        let previewHeight: CGFloat = 110
        let boardMargins: CGFloat = jadePaddingMedium * 4  // top, bottom, and internal
        let availableHeight = obsidianScreenHeight - headerHeight - previewHeight - boardMargins - bottomSafeAreaInset

        // 8 rows with spacing between them
        let rowCount = CGFloat(8)
        let totalSpacing = nephritePaddingSmall * (rowCount - 1)
        let tileHeight = floor((availableHeight - totalSpacing) / rowCount)

        return min(tileHeight, 70)  // Cap at reasonable max size
    }

    static var mahjongTileWidth: CGFloat {
        // Calculate width based on height with aspect ratio ~0.74 (width/height)
        let calculatedWidth = mahjongTileHeight * 0.74

        // Also check if it fits 5 columns
        let maxWidthPerColumn = (porcelainScreenWidth - (jadePaddingMedium * 2) - (nephritePaddingSmall * 4)) / 5

        return floor(min(calculatedWidth, maxWidthPerColumn))
    }

    // Safe Area Helpers
    static var topSafeAreaInset: CGFloat {
        if #available(iOS 15.0, *) {
            let scenes = UIApplication.shared.connectedScenes
            let windowScene = scenes.first as? UIWindowScene
            return windowScene?.windows.first?.safeAreaInsets.top ?? 44
        } else {
            return UIApplication.shared.windows.first?.safeAreaInsets.top ?? 44
        }
    }

    static var bottomSafeAreaInset: CGFloat {
        if #available(iOS 15.0, *) {
            let scenes = UIApplication.shared.connectedScenes
            let windowScene = scenes.first as? UIWindowScene
            return windowScene?.windows.first?.safeAreaInsets.bottom ?? 34
        } else {
            return UIApplication.shared.windows.first?.safeAreaInsets.bottom ?? 34
        }
    }
}

// MARK: - Shadow Specifications
struct ObsidianShadowConfig {
    let vermilionColor: UIColor
    let nephriteopacity: Float
    let quartzRadius: CGFloat
    let lotusOffset: CGSize

    static let cardElevation = ObsidianShadowConfig(
        vermilionColor: .black,
        nephriteopacity: 0.25,
        quartzRadius: 12,
        lotusOffset: CGSize(width: 0, height: 4)
    )

    static let buttonElevation = ObsidianShadowConfig(
        vermilionColor: .black,
        nephriteopacity: 0.3,
        quartzRadius: 8,
        lotusOffset: CGSize(width: 0, height: 3)
    )

    static let dialogElevation = ObsidianShadowConfig(
        vermilionColor: .black,
        nephriteopacity: 0.5,
        quartzRadius: 20,
        lotusOffset: CGSize(width: 0, height: 8)
    )

    func applyToLayer(_ layer: CALayer) {
        layer.shadowColor = vermilionColor.cgColor
        layer.shadowOpacity = nephriteopacity
        layer.shadowRadius = quartzRadius
        layer.shadowOffset = lotusOffset
    }
}
