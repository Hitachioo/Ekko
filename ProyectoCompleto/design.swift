//
//  design.swift
//  frontEndMar
//
//  Created by mar <3 on 05/05/26.
//
import SwiftUI
import Combine

// Colores
struct EKKOColors {
    static let primary         = Color(hex: "#1A4A2E")
    static let primaryLight    = Color(hex: "#2D6A45")
    static let accent          = Color(hex: "#4CAF7D")
    static let accentSoft      = Color("ekko-accentSoft")
    static let background      = Color("ekko-background")
    static let beige           = Color("ekko-beige")
    static let cardBg          = Color("ekko-card")
    static let textPrimary     = Color("ekko-textPrimary")
    static let textSecondary   = Color("ekko-textSecondary")
    static let textOnDark      = Color.white
    static let statCardBg      = Color(hex: "#2D5A3D")
    static let tagBgSelected   = Color(hex: "#1A4A2E")
    static let tagBgUnselected = Color("ekko-tagBgUnselected")
    static let danger          = Color(hex: "#E53935")
    static let warning         = Color(hex: "#FB8C00")
    static let success         = Color(hex: "#43A047")
    static let scanResultBg    = Color("ekko-scanBg")
    static let walmartBlue     = Color(hex: "#0071CE")
    static let oxxoRed         = Color(hex: "#E53935")
    static let sevenEleven     = Color(hex: "#006F3C")
}

extension Color {
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let a, r, g, b: UInt64
        switch hex.count {
        case 3:
            (a, r, g, b) = (255, (int >> 8) * 17, (int >> 4 & 0xF) * 17, (int & 0xF) * 17)
        case 6:
            (a, r, g, b) = (255, int >> 16, int >> 8 & 0xFF, int & 0xFF)
        case 8:
            (a, r, g, b) = (int >> 24, int >> 16 & 0xFF, int >> 8 & 0xFF, int & 0xFF)
        default:
            (a, r, g, b) = (255, 0, 0, 0)
        }
        self.init(
            .sRGB,
            red: Double(r) / 255,
            green: Double(g) / 255,
            blue: Double(b) / 255,
            opacity: Double(a) / 255
        )
    }
}

// Tipografía
struct EKKOFonts {
    static let largeTitle  = Font.system(size: 28, weight: .bold,     design: .rounded)
    static let title       = Font.system(size: 22, weight: .bold,     design: .rounded)
    static let title2      = Font.system(size: 20, weight: .bold,     design: .rounded)
    static let headline    = Font.system(size: 17, weight: .semibold)
    static let body        = Font.system(size: 15, weight: .regular)
    static let subheadline = Font.system(size: 13, weight: .regular)
    static let caption     = Font.system(size: 12, weight: .regular)
    static let statNumber  = Font.system(size: 24, weight: .bold,     design: .rounded)
}

// Spacing
struct EKKOSpacing {
    static let xs: CGFloat = 4
    static let sm: CGFloat = 8
    static let md: CGFloat = 16
    static let lg: CGFloat = 24
    static let xl: CGFloat = 32
    static let horizontalPadding: CGFloat = 20
}

// Radios
struct EKKORadius {
    static let sm: CGFloat = 8
    static let md: CGFloat = 12
    static let lg: CGFloat = 16
    static let xl: CGFloat = 20
    static let card: CGFloat = 20
    static let chip: CGFloat = 20
}

struct EKKOCardStyle: ViewModifier {
    var bgColor: Color = EKKOColors.cardBg
    func body(content: Content) -> some View {
        content
            .background(bgColor)
            .clipShape(RoundedRectangle(cornerRadius: EKKORadius.card))
            .shadow(color: .black.opacity(0.06), radius: 6, x: 0, y: 2)
    }
}

extension View {
    func ekkoCard(bgColor: Color = EKKOColors.cardBg) -> some View {
        modifier(EKKOCardStyle(bgColor: bgColor))
    }
}

enum AppTheme: String, CaseIterable {
    case system = "system"
    case light  = "light"
    case dark   = "dark"

    var displayName: String {
        switch self {
        case .system: return L("theme_system")
        case .light:  return L("theme_light")
        case .dark:   return L("theme_dark")
        }
    }

    var icon: String {
        switch self {
        case .system: return "circle.lefthalf.filled"
        case .light:  return "sun.max.fill"
        case .dark:   return "moon.fill"
        }
    }
    var iconColor: Color {
        switch self {
        case .system: return EKKOColors.textSecondary
        case .light:  return Color(hex: "#E65100")
        case .dark:   return Color(hex: "#5C6BC0")
        }
    }
    var iconBgColor: Color {
        switch self {
        case .system: return Color("ekko-settingsIconBg")
        case .light:  return Color(hex: "#FFF3E0")
        case .dark:   return Color("ekko-themeDarkBg")
        }
    }
    var colorScheme: ColorScheme? {
        switch self {
        case .system: return nil
        case .light:  return .light
        case .dark:   return .dark
        }
    }
}

class ThemeManager: ObservableObject {
    static let shared = ThemeManager()

    @Published var current: AppTheme {
        didSet {
            UserDefaults.standard.set(current.rawValue, forKey: "appTheme")
        }
    }

    private init() {
        let saved = UserDefaults.standard.string(forKey: "appTheme") ?? ""
        self.current = AppTheme(rawValue: saved) ?? .system
    }
}
