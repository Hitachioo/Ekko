import SwiftUI

struct SettingsView: View {
    @Environment(\.dismiss) private var dismiss

    @State private var pushNotifications = true
    @State private var reminders = false
    @State private var cameraAccess = true
    @State private var locationAccess = true
    @State private var emailNotifs = false
    @EnvironmentObject private var languageManager: LanguageManager
    @StateObject private var themeManager = ThemeManager.shared

    var body: some View {
        let _ = languageManager.currentLanguage 
        NavigationStack {
            ScrollView {
                VStack(spacing: EKKOSpacing.lg) {

                    SettingsSection(title: L("appearance")) {
                        VStack(spacing: 0) {
                            ForEach(Array(AppTheme.allCases.enumerated()), id: \.element) { index, theme in
                                ThemeOptionRow(
                                    theme: theme,
                                    isSelected: themeManager.current == theme
                                ) {
                                    withAnimation(.easeInOut(duration: 0.2)) {
                                        themeManager.current = theme
                                    }
                                }
                                if index < AppTheme.allCases.count - 1 {
                                    Divider().padding(.leading, 64)
                                }
                            }
                        }
                    }

                    SettingsSection(title: L("notifications")) {
                        SettingsToggleRow(
                            icon: "bell",
                            iconBgColor: Color(hex: "#FFF3E0"),
                            iconColor: Color(hex: "#E65100"),
                            title: L("push_notifs"),
                            subtitle: L("push_notifs_subtitle"),
                            isOn: $pushNotifications
                        )
                    }

                    SettingsSection(title: L("permissions")) {
                        SettingsToggleRow(
                            icon: "camera",
                            iconBgColor: Color(hex: "#E3F2FD"),
                            iconColor: Color(hex: "#1565C0"),
                            title: L("camera"),
                            subtitle: L("camera_subtitle"),
                            isOn: $cameraAccess
                        )

                        Divider().padding(.leading, 64)

                        SettingsToggleRow(
                            icon: "location",
                            iconBgColor: Color(hex: "#FCE4EC"),
                            iconColor: EKKOColors.danger,
                            title: L("location"),
                            subtitle: L("location_subtitle"),
                            isOn: $locationAccess
                        )
                    }

                    SettingsSection(title: L("language_section")) {
                        HStack(spacing: EKKOSpacing.md) {
                            ZStack {
                                RoundedRectangle(cornerRadius: 8)
                                    .fill(Color(hex: "#F3F3F3"))
                                    .frame(width: 36, height: 36)
                                Image(systemName: "globe")
                                    .font(.system(size: 18))
                                    .foregroundColor(EKKOColors.textSecondary)
                            }

                            Text(L("language"))
                                .font(EKKOFonts.headline)
                                .foregroundColor(EKKOColors.textPrimary)

                            Spacer()

                            HStack(spacing: 0) {
                                LanguageOption(label: "Español", isSelected: languageManager.currentLanguage == "es") {
                                    languageManager.currentLanguage = "es"
                                }
                                LanguageOption(label: "English", isSelected: languageManager.currentLanguage == "en") {
                                    languageManager.currentLanguage = "en"
                                }
                            }
                            .background(EKKOColors.background)
                            .clipShape(Capsule())
                        }
                        .padding(EKKOSpacing.md)
                    }
                }
                .padding(.vertical, EKKOSpacing.md)
                .padding(.bottom, EKKOSpacing.xl)
            }
            .background(EKKOColors.background.ignoresSafeArea())
            .navigationTitle(L("settings_title"))
            .navigationBarTitleDisplayMode(.large)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button { dismiss() } label: {
                        HStack(spacing: 4) {
                            Image(systemName: "chevron.left")
                                .font(.system(size: 14, weight: .semibold))
                            Text(L("back"))
                        }
                        .foregroundColor(EKKOColors.primary)
                    }
                }
            }
        }
    }
}

struct ThemeOptionRow: View {
    let theme: AppTheme
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: EKKOSpacing.md) {
                ZStack {
                    RoundedRectangle(cornerRadius: 8)
                        .fill(theme.iconBgColor)
                        .frame(width: 36, height: 36)
                    Image(systemName: theme.icon)
                        .font(.system(size: 16, weight: .medium))
                        .foregroundColor(theme.iconColor)
                }
                Text(theme.displayName)
                    .font(EKKOFonts.headline)
                    .foregroundColor(EKKOColors.textPrimary)
                Spacer()
                ZStack {
                    Circle()
                        .strokeBorder(
                            isSelected ? EKKOColors.primary : EKKOColors.textSecondary.opacity(0.3),
                            lineWidth: isSelected ? 0 : 1.5
                        )
                        .frame(width: 22, height: 22)
                    if isSelected {
                        Circle()
                            .fill(EKKOColors.primary)
                            .frame(width: 22, height: 22)
                        Image(systemName: "checkmark")
                            .font(.system(size: 11, weight: .bold))
                            .foregroundColor(.white)
                    }
                }
            }
            .padding(EKKOSpacing.md)
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
    }
}

struct SettingsSection<Content: View>: View {
    let title: String
    @ViewBuilder let content: Content

    var body: some View {
        VStack(alignment: .leading, spacing: EKKOSpacing.sm) {
            Text(title)
                .font(EKKOFonts.caption)
                .fontWeight(.semibold)
                .foregroundColor(EKKOColors.textSecondary)
                .tracking(1.2)
                .padding(.horizontal, EKKOSpacing.horizontalPadding)
            VStack(spacing: 0) { content }
                .background(EKKOColors.cardBg)
                .clipShape(RoundedRectangle(cornerRadius: EKKORadius.card))
                .shadow(color: .black.opacity(0.05), radius: 4, x: 0, y: 2)
                .padding(.horizontal, EKKOSpacing.horizontalPadding)
        }
    }
}

struct SettingsToggleRow: View {
    let icon: String
    let iconBgColor: Color
    let iconColor: Color
    let title: String
    let subtitle: String
    @Binding var isOn: Bool

    var body: some View {
        HStack(spacing: EKKOSpacing.md) {
            ZStack {
                RoundedRectangle(cornerRadius: 8)
                    .fill(iconBgColor)
                    .frame(width: 36, height: 36)
                Image(systemName: icon)
                    .font(.system(size: 16, weight: .medium))
                    .foregroundColor(iconColor)
            }
            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(EKKOFonts.headline)
                    .foregroundColor(EKKOColors.textPrimary)
                Text(subtitle)
                    .font(EKKOFonts.caption)
                    .foregroundColor(EKKOColors.textSecondary)
            }
            Spacer()
            Toggle("", isOn: $isOn)
                .tint(EKKOColors.primary)
                .labelsHidden()
        }
        .padding(EKKOSpacing.md)
    }
}

struct LanguageOption: View {
    let label: String
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(label)
                .font(EKKOFonts.subheadline)
                .fontWeight(.medium)
                .foregroundColor(isSelected ? EKKOColors.primary : EKKOColors.textSecondary)
                .padding(.horizontal, EKKOSpacing.md)
                .padding(.vertical, 8)
                .background(isSelected ? .white : Color.clear)
                .clipShape(Capsule())
                .shadow(color: isSelected ? .black.opacity(0.08) : .clear, radius: 3, x: 0, y: 1)
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    SettingsView()
        .environmentObject(LanguageManager.shared)
}
