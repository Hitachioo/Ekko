//
//  home.swift
//  frontEndMar
//
//  Created by mar <3 on 05/05/26.
//
import SwiftUI
import Combine

struct HomeView: View {
    @EnvironmentObject var appState: AppState
    @State private var showSettings = false
    @EnvironmentObject var languageManager: LanguageManager
    

    var body: some View {
        let _ = languageManager.currentLanguage
        NavigationStack {
            ScrollView {
                VStack(spacing: 0) {
                    HStack(alignment: .bottom) {
                        VStack(alignment: .leading, spacing: 6) {
                            Text(L("welcome"))
                                .font(.system(size: 14, weight: .regular))
                                .foregroundColor(EKKOColors.textSecondary)
                            Image("logo")
                                .resizable()
                                .scaledToFit()
                                .frame(height: 40)
                        }
                        Spacer()
                        Button {
                            showSettings = true
                        } label: {
                            Image(systemName: "gear")
                                .font(.system(size: 22, weight: .medium))
                                .foregroundColor(EKKOColors.primary)
                        }
                        .padding(.bottom, 6)
                    }
                    .padding(.horizontal, EKKOSpacing.horizontalPadding)
                    .padding(.top, EKKOSpacing.lg)
                    .padding(.bottom, EKKOSpacing.md)

                    FactCarousel()
                        .padding(.horizontal, EKKOSpacing.horizontalPadding)

                    HStack {
                        Text(L("what_to_do"))                            .font(EKKOFonts.title2)
                            .foregroundColor(EKKOColors.textPrimary)
                        Spacer()
                    }
                    .padding(.horizontal, EKKOSpacing.horizontalPadding)
                    .padding(.top, EKKOSpacing.lg)
                    .padding(.bottom, EKKOSpacing.sm)

                    VStack(spacing: EKKOSpacing.sm) {
                        HomeActionButton(
                            icon: "arrow.3.trianglepath",
                            title: L("scan"),
                            subtitle: L("scan_subtitle"),
                            isPrimary: true
                        ) { appState.selectedTab = .scan }

                        HomeActionButton(
                            icon: "magnifyingglass",
                            title: L("info"),
                            subtitle: L("info_subtitle"),
                            isPrimary: false
                        ) { appState.selectedTab = .info }

                        HomeActionButton(
                            icon: "location",
                            title: L("map"),
                            subtitle: L("map_subtitle"),
                            isPrimary: false
                        ) { appState.selectedTab = .map }
                    }
                    .padding(.horizontal, EKKOSpacing.horizontalPadding)
                    .padding(.bottom, EKKOSpacing.xl)
                }
            }
            .background(EKKOColors.beige.ignoresSafeArea())
            .navigationBarHidden(true)
            .sheet(isPresented: $showSettings) {
                SettingsView()
                    .environmentObject(ThemeManager.shared)
                    .environmentObject(LanguageManager.shared)
            }
        }
    }
}

struct FactCard: Identifiable {
    let id = UUID()
    let icon: String
    let category: String
    let fact: String
    let accentColor: Color
}

struct FactCarousel: View {
    @EnvironmentObject var languageManager: LanguageManager
    @State private var currentIndex = 0
    @State private var timer = Timer.publish(every: 5, on: .main, in: .common).autoconnect()

    var cards: [FactCard] {
        let _ = languageManager.currentLanguage  // fuerza redibujado
        return [
            FactCard(icon: "trash.fill",
                category: L("fact1_category"),
                fact: L("fact1_text"),
                accentColor: Color(hex: "#1A4A2E")),
            FactCard(icon: "drop.fill",
                category: L("fact2_category"),
                fact: L("fact2_text"),
                accentColor: Color(hex: "#2D6A45")),
            FactCard(icon: "leaf.fill",
                category: L("fact3_category"),
                fact: L("fact3_text"),
                accentColor: Color(hex: "#3D7A55")),
        ]
    }

    var body: some View {
        VStack(spacing: EKKOSpacing.sm) {
            TabView(selection: $currentIndex) {
                ForEach(Array(cards.enumerated()), id: \.element.id) { index, card in
                    FactCardView(card: card).tag(index)
                }
            }
            .tabViewStyle(.page(indexDisplayMode: .never))
            .frame(height: 160)

            HStack(spacing: 6) {
                ForEach(0..<cards.count, id: \.self) { index in
                    Capsule()
                        .fill(index == currentIndex ? EKKOColors.primary : EKKOColors.primary.opacity(0.2))
                        .frame(width: index == currentIndex ? 20 : 6, height: 6)
                        .animation(.easeInOut(duration: 0.3), value: currentIndex)
                }
            }
        }
        .onReceive(timer) { _ in
            withAnimation(.easeInOut(duration: 0.5)) {
                currentIndex = (currentIndex + 1) % cards.count
            }
        }
    }
}

struct FactCardView: View {
    let card: FactCard

    var body: some View {
        HStack(spacing: EKKOSpacing.md) {
            ZStack {
                Circle()
                    .fill(.white.opacity(0.15))
                    .frame(width: 56, height: 56)
                Image(systemName: card.icon)
                    .font(.system(size: 26, weight: .medium))
                    .foregroundColor(.white)
            }

            VStack(alignment: .leading, spacing: 6) {
                Text(card.category)
                    .font(.system(size: 11, weight: .semibold))
                    .foregroundColor(.white.opacity(0.75))
                    .tracking(0.5)
                Text(card.fact)
                    .font(.system(size: 14, weight: .medium))
                    .foregroundColor(.white)
                    .lineSpacing(3)
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
        .padding(EKKOSpacing.lg)
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .leading)
        .background(
            LinearGradient(
                colors: [card.accentColor, card.accentColor.opacity(0.75)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        )
        .clipShape(RoundedRectangle(cornerRadius: 26))
    }
}

struct HomeActionButton: View {
    let icon: String
    let title: String
    let subtitle: String
    let isPrimary: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: EKKOSpacing.md) {
                ZStack {
                    Circle()
                        .fill(isPrimary ? EKKOColors.statCardBg : EKKOColors.accentSoft)
                        .frame(width: 44, height: 44)
                    Image(systemName: icon)
                        .font(.system(size: 18, weight: .medium))
                        .foregroundColor(isPrimary ? .white : EKKOColors.primary)
                }
                VStack(alignment: .leading, spacing: 2) {
                    Text(title)
                        .font(EKKOFonts.headline)
                        .foregroundColor(isPrimary ? .white : EKKOColors.textPrimary)
                    Text(subtitle)
                        .font(EKKOFonts.subheadline)
                        .foregroundColor(isPrimary ? .white.opacity(0.75) : EKKOColors.textSecondary)
                }
                Spacer()
                Image(systemName: "chevron.right")
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundColor(isPrimary ? .white.opacity(0.7) : EKKOColors.textSecondary)
            }
            .padding(.horizontal, EKKOSpacing.md)
            .padding(.vertical, EKKOSpacing.md)
            .frame(maxWidth: .infinity)
            .background(isPrimary ? EKKOColors.primary : EKKOColors.cardBg)
            .clipShape(RoundedRectangle(cornerRadius: 22))
            .shadow(color: .black.opacity(isPrimary ? 0 : 0.06), radius: 6, x: 0, y: 2)
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    HomeView()
        .environmentObject(AppState())
        .environmentObject(LanguageManager.shared)
}
