import SwiftUI
import UIKit

struct DesignSystem {
    static let colors = ColorPalette()
    static let spacing = Spacing()
    static let typography = Typography()
}

struct ColorPalette {
    let darkBg = Color.adaptive(
        light: UIColor(red: 0.94, green: 0.95, blue: 0.98, alpha: 1),
        dark: UIColor(red: 0.05, green: 0.05, blue: 0.08, alpha: 1)
    )
    let darkBgSecondary = Color.adaptive(
        light: UIColor(red: 0.89, green: 0.91, blue: 0.96, alpha: 1),
        dark: UIColor(red: 0.08, green: 0.08, blue: 0.12, alpha: 1)
    )
    let accentBlue = Color.adaptive(
        light: UIColor(red: 0.08, green: 0.42, blue: 0.86, alpha: 1),
        dark: UIColor(red: 0.28, green: 0.64, blue: 1.0, alpha: 1)
    )
    let accentPurple = Color.adaptive(
        light: UIColor(red: 0.52, green: 0.18, blue: 0.82, alpha: 1),
        dark: UIColor(red: 0.74, green: 0.38, blue: 1.0, alpha: 1)
    )
    let textPrimary = Color.adaptive(
        light: UIColor(red: 0.10, green: 0.12, blue: 0.18, alpha: 1),
        dark: UIColor(red: 0.95, green: 0.95, blue: 0.98, alpha: 1)
    )
    let textSecondary = Color.adaptive(
        light: UIColor(red: 0.32, green: 0.36, blue: 0.44, alpha: 1),
        dark: UIColor(red: 0.72, green: 0.74, blue: 0.80, alpha: 1)
    )
    let glass = Color.adaptive(
        light: UIColor(red: 1.0, green: 1.0, blue: 1.0, alpha: 0.72),
        dark: UIColor(red: 0.15, green: 0.15, blue: 0.20, alpha: 0.40)
    )
    let glassHover = Color.adaptive(
        light: UIColor(red: 0.96, green: 0.97, blue: 1.0, alpha: 0.88),
        dark: UIColor(red: 0.20, green: 0.20, blue: 0.25, alpha: 0.60)
    )
    let markBlue = Color.adaptive(
        light: UIColor(red: 0.08, green: 0.42, blue: 0.86, alpha: 1),
        dark: UIColor(red: 0.28, green: 0.64, blue: 1.0, alpha: 1)
    )
    let markPurple = Color.adaptive(
        light: UIColor(red: 0.52, green: 0.18, blue: 0.82, alpha: 1),
        dark: UIColor(red: 0.74, green: 0.38, blue: 1.0, alpha: 1)
    )
    let energyBlue = Color.adaptive(
        light: UIColor(red: 0.08, green: 0.42, blue: 0.86, alpha: 1),
        dark: UIColor(red: 0.28, green: 0.64, blue: 1.0, alpha: 1)
    )
    let unavailable = Color.adaptive(
        light: UIColor(red: 0.55, green: 0.57, blue: 0.62, alpha: 1),
        dark: UIColor(red: 0.40, green: 0.40, blue: 0.45, alpha: 1)
    )
    let onAccent = Color.white
}

struct Spacing {
    let xs: CGFloat = 4
    let sm: CGFloat = 8
    let md: CGFloat = 16
    let lg: CGFloat = 24
    let xl: CGFloat = 32
    let xxl: CGFloat = 48
}

struct Typography {
    let titleFont: Font = .app(size: 54, weight: .thin)
    let subtitleFont: Font = .app(size: 16, weight: .light)
    let buttonFont: Font = .app(size: 17, weight: .medium)
    let smallFont: Font = .app(size: 12, weight: .light)
    let sectionTitleFont: Font = .app(size: 16, weight: .medium)
    let descriptionFont: Font = .app(size: 14, weight: .light)
    let cardTitleFont: Font = .app(size: 18, weight: .semibold)
    let scoreLargeFont: Font = .app(size: 36, weight: .light)
    let turnLabelFont: Font = .app(size: 12, weight: .light)
}

extension Color {
    static func adaptive(light: UIColor, dark: UIColor) -> Color {
        Color(UIColor { trait in
            trait.userInterfaceStyle == .dark ? dark : light
        })
    }
}
