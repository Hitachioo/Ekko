//
//  centrosDeAcopio.swift
//  frontEndMar
//
//  Created by mar <3 on 05/05/26.
//
import SwiftUI
import MapKit

struct RecycleCenter: Identifiable {
    let id = UUID()
    let name: String
    let address: String
    let hours: String
    let distance: String
    let type: CenterType
    let coordinate: CLLocationCoordinate2D
    let acceptedWastes: [WasteType]

    enum CenterType: String {
        case walmart        = "Walmart"
        case oxxo           = "OXXO"
        case ecolana        = "Ecolana"
        case recyclapetCDMX = "ReciclaPet"
    }

    enum WasteType: String, CaseIterable {
        case pet      = "PET"
        case latas    = "Latas"
        case vidrio   = "Vidrio"
        case organico = "Orgánicos"
        case baterias = "Baterías"
        case carton   = "Cartón"
        case electro  = "Electrónicos"

        var iconName: String {
            switch self {
            case .pet:      return "drop.fill"
            case .latas:    return "cylinder.fill"
            case .vidrio:   return "wineglass"
            case .organico: return "leaf.fill"
            case .baterias: return "battery.100"
            case .carton:   return "shippingbox.fill"
            case .electro:  return "desktopcomputer"
            }
        }
        var color: Color {
            switch self {
            case .pet:      return EKKOColors.primary
            case .latas:    return Color.gray
            case .vidrio:   return Color.teal
            case .organico: return Color.green
            case .baterias: return Color.yellow
            case .carton:   return Color.brown
            case .electro:  return Color.indigo
            }
        }
        var isAvailable: Bool {
            self == .pet || self == .latas
        }
    }

    var iconName: String {
        switch type {
        case .walmart:        return "cart.fill"
        case .oxxo:           return "building.2.fill"
        case .ecolana:        return "leaf.circle.fill"
        case .recyclapetCDMX: return "arrow.3.trianglepath"
        }
    }
    var iconColor: Color {
        switch type {
        case .walmart:        return EKKOColors.walmartBlue
        case .oxxo:           return EKKOColors.oxxoRed
        case .ecolana:        return Color(hex: "#388E3C")
        case .recyclapetCDMX: return EKKOColors.primary
        }
    }
}

struct MapView: View {
    @State private var selectedFilter: RecycleCenter.CenterType? = nil
    @State private var selectedWaste: RecycleCenter.WasteType? = nil
    @State private var showWasteSheet = false
    @State private var showComingSoon = false
    @State private var comingSoonName = ""
    @State private var searchText = ""
    @FocusState private var searchFocused: Bool
    @State private var region = MKCoordinateRegion(
        center: CLLocationCoordinate2D(latitude: 19.4767, longitude: -99.1355),
        span: MKCoordinateSpan(latitudeDelta: 0.04, longitudeDelta: 0.04)
    )

    let allCenters: [RecycleCenter] = [
        RecycleCenter(
            name: "Walmart Vallejo",
            address: "Av. Vallejo 1200",
            hours: "7:00–20:00",
            distance: "1.2 km",
            type: .walmart,
            coordinate: CLLocationCoordinate2D(latitude: 19.484, longitude: -99.145),
            acceptedWastes: [.pet, .latas]
        ),
        RecycleCenter(
            name: "OXXO Lindavista",
            address: "Calzada Vallejo 820",
            hours: "24h",
            distance: "1.8 km",
            type: .oxxo,
            coordinate: CLLocationCoordinate2D(latitude: 19.472, longitude: -99.130),
            acceptedWastes: [.pet, .latas]
        ),
        RecycleCenter(
            name: "Ecolana Condesa",
            address: "Av. Ámsterdam 92",
            hours: "9:00–18:00",
            distance: "2.1 km",
            type: .ecolana,
            coordinate: CLLocationCoordinate2D(latitude: 19.412, longitude: -99.171),
            acceptedWastes: [.pet, .vidrio, .carton]
        ),
        RecycleCenter(
            name: "ReciclaPet CDMX",
            address: "Cerrada del Álamo 14",
            hours: "9:00–17:00",
            distance: "2.4 km",
            type: .recyclapetCDMX,
            coordinate: CLLocationCoordinate2D(latitude: 19.468, longitude: -99.140),
            acceptedWastes: [.latas]
        ),
        RecycleCenter(
            name: "OXXO Peralvillo",
            address: "Eje 1 Norte 540",
            hours: "24h",
            distance: "2.8 km",
            type: .oxxo,
            coordinate: CLLocationCoordinate2D(latitude: 19.462, longitude: -99.138),
            acceptedWastes: [.pet, .latas]
        ),
    ]

    var filteredCenters: [RecycleCenter] {
        var result = allCenters
        if let filter = selectedFilter {
            result = result.filter { $0.type == filter }
        }
        if let waste = selectedWaste, waste.isAvailable {
            result = result.filter { $0.acceptedWastes.contains(waste) }
        }
        if !searchText.isEmpty {
            let q = searchText.lowercased()
            result = result.filter {
                $0.name.lowercased().contains(q) ||
                $0.address.lowercased().contains(q) ||
                $0.type.rawValue.lowercased().contains(q) ||
                $0.acceptedWastes.contains(where: { $0.rawValue.lowercased().contains(q) })
            }
        }
        return result
    }

    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                VStack(alignment: .leading, spacing: EKKOSpacing.sm) {
                    HStack {
                        VStack(alignment: .leading, spacing: 2) {
                            Text("Centros de Acopio")
                                .font(.system(size: 28, weight: .bold, design: .rounded))
                                .foregroundColor(EKKOColors.primary)
                            Text("Ciudad de México")
                                .font(EKKOFonts.subheadline)
                                .foregroundColor(EKKOColors.textSecondary)
                        }
                        Spacer()
                    }
                    .padding(.horizontal, EKKOSpacing.horizontalPadding)
                    .padding(.top, EKKOSpacing.lg)

                    HStack(spacing: EKKOSpacing.sm) {
                        HStack {
                            Image(systemName: "magnifyingglass")
                                .foregroundColor(searchText.isEmpty ? EKKOColors.textSecondary : EKKOColors.primary)
                            TextField("Buscar tienda o tipo de residuo...", text: $searchText)
                                .font(EKKOFonts.body)
                                .focused($searchFocused)
                            if !searchText.isEmpty {
                                Button {
                                    searchText = ""
                                    searchFocused = false
                                } label: {
                                    Image(systemName: "xmark.circle.fill")
                                        .foregroundColor(EKKOColors.textSecondary)
                                }
                            }
                        }
                        .padding(EKKOSpacing.md)
                        .background(EKKOColors.cardBg)
                        .clipShape(RoundedRectangle(cornerRadius: EKKORadius.md))
                        .overlay(
                            RoundedRectangle(cornerRadius: EKKORadius.md)
                                .strokeBorder(searchFocused ? EKKOColors.primary.opacity(0.5) : Color.clear, lineWidth: 1.5)
                        )

                        Button {
                            showWasteSheet = true
                        } label: {
                            ZStack(alignment: .topTrailing) {
                                Image(systemName: "line.3.horizontal.decrease.circle.fill")
                                    .font(.system(size: 38))
                                    .foregroundColor(selectedWaste != nil ? EKKOColors.primary : EKKOColors.textSecondary.opacity(0.5))
                                if selectedWaste != nil {
                                    Circle()
                                        .fill(EKKOColors.primary)
                                        .frame(width: 10, height: 10)
                                        .offset(x: 2, y: -2)
                                }
                            }
                        }
                        .buttonStyle(.plain)
                    }
                    .padding(.horizontal, EKKOSpacing.horizontalPadding)

                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: EKKOSpacing.sm) {
                            Button {
                                selectedFilter = nil
                            } label: {
                                Text("Todos")
                                    .font(EKKOFonts.subheadline).fontWeight(.semibold)
                                    .foregroundColor(selectedFilter == nil ? .white : EKKOColors.textPrimary)
                                    .padding(.horizontal, EKKOSpacing.md).padding(.vertical, 8)
                                    .background(selectedFilter == nil ? EKKOColors.primary : EKKOColors.cardBg)
                                    .clipShape(Capsule())
                            }
                            .buttonStyle(.plain)
                            CenterFilterChip(
                                label: "Walmart",
                                color: EKKOColors.walmartBlue,
                                isSelected: selectedFilter == .walmart
                            ) { selectedFilter = selectedFilter == .walmart ? nil : .walmart }
                            CenterFilterChip(
                                label: "OXXO",
                                color: EKKOColors.oxxoRed,
                                isSelected: selectedFilter == .oxxo
                            ) { selectedFilter = selectedFilter == .oxxo ? nil : .oxxo }
                            CenterFilterChip(
                                label: "Ecolana",
                                color: Color(hex: "#388E3C"),
                                isSelected: selectedFilter == .ecolana
                            ) { selectedFilter = selectedFilter == .ecolana ? nil : .ecolana }
                            CenterFilterChip(
                                label: "ReciclaPet",
                                color: EKKOColors.primary,
                                isSelected: selectedFilter == .recyclapetCDMX
                            ) { selectedFilter = selectedFilter == .recyclapetCDMX ? nil : .recyclapetCDMX }
                        }
                        .padding(.horizontal, EKKOSpacing.horizontalPadding)
                    }

                    if let waste = selectedWaste {
                        HStack(spacing: EKKOSpacing.sm) {
                            Image(systemName: waste.iconName)
                                .font(.system(size: 12, weight: .semibold))
                            Text(waste.rawValue)
                                .font(EKKOFonts.subheadline).fontWeight(.semibold)
                            Button {
                                selectedWaste = nil
                            } label: {
                                Image(systemName: "xmark")
                                    .font(.system(size: 11, weight: .bold))
                            }
                        }
                        .foregroundColor(.white)
                        .padding(.horizontal, EKKOSpacing.md).padding(.vertical, 7)
                        .background(waste.color)
                        .clipShape(Capsule())
                        .padding(.horizontal, EKKOSpacing.horizontalPadding)
                        .transition(.scale.combined(with: .opacity))
                    }
                }
                .padding(.bottom, EKKOSpacing.sm)
                .background(EKKOColors.beige)
                .animation(.easeInOut(duration: 0.2), value: selectedWaste)

                ZStack(alignment: .bottomLeading) {
                    Map(coordinateRegion: $region, annotationItems: filteredCenters) { center in
                        MapAnnotation(coordinate: center.coordinate) {
                            MapPinView(center: center)
                        }
                    }
                    .frame(height: 200)
                    .clipShape(RoundedRectangle(cornerRadius: EKKORadius.card))

                    VStack(spacing: 0) {
                        Button {
                            withAnimation {
                                region.span.latitudeDelta  = max(region.span.latitudeDelta  / 2, 0.002)
                                region.span.longitudeDelta = max(region.span.longitudeDelta / 2, 0.002)
                            }
                        } label: {
                            Image(systemName: "plus")
                                .font(.system(size: 16, weight: .semibold))
                                .foregroundColor(EKKOColors.textPrimary)
                                .frame(width: 36, height: 36)
                        }
                        Divider().frame(width: 36)
                        Button {
                            withAnimation {
                                region.span.latitudeDelta  = min(region.span.latitudeDelta  * 2, 1.0)
                                region.span.longitudeDelta = min(region.span.longitudeDelta * 2, 1.0)
                            }
                        } label: {
                            Image(systemName: "minus")
                                .font(.system(size: 16, weight: .semibold))
                                .foregroundColor(EKKOColors.textPrimary)
                                .frame(width: 36, height: 36)
                        }
                    }
                    .background(.white)
                    .clipShape(RoundedRectangle(cornerRadius: 10))
                    .shadow(color: .black.opacity(0.15), radius: 4, x: 0, y: 2)
                    .padding(.leading, EKKOSpacing.horizontalPadding + 8)
                    .padding(.bottom, 12)
                }
                .padding(.horizontal, EKKOSpacing.horizontalPadding)
                .padding(.top, EKKOSpacing.sm)
                .background(EKKOColors.beige)

                HStack {
                    Text(filteredCenters.isEmpty ? "Sin resultados" : "\(filteredCenters.count) centros cercanos")
                        .font(EKKOFonts.subheadline)
                        .foregroundColor(EKKOColors.textSecondary)
                    Spacer()
                }
                .padding(.horizontal, EKKOSpacing.horizontalPadding)
                .padding(.vertical, EKKOSpacing.sm)
                .background(EKKOColors.beige)

                ScrollView {
                    if filteredCenters.isEmpty {
                        VStack(spacing: EKKOSpacing.sm) {
                            Image(systemName: "location.slash")
                                .font(.system(size: 36))
                                .foregroundColor(EKKOColors.textSecondary.opacity(0.4))
                            Text("No encontramos centros\nque coincidan con tu búsqueda")
                                .font(EKKOFonts.body)
                                .foregroundColor(EKKOColors.textSecondary)
                                .multilineTextAlignment(.center)
                        }
                        .padding(.top, EKKOSpacing.xl)
                    } else {
                        VStack(spacing: EKKOSpacing.sm) {
                            ForEach(filteredCenters) { center in
                                CenterRow(center: center)
                            }
                        }
                        .padding(.horizontal, EKKOSpacing.horizontalPadding)
                        .padding(.bottom, EKKOSpacing.xl)
                    }
                }
                .background(EKKOColors.beige)
            }
            .background(EKKOColors.beige.ignoresSafeArea())
            .navigationBarHidden(true)
            .alert("En desarrollo...", isPresented: $showComingSoon) {
                Button("Entendido", role: .cancel) {}
            } message: {
                Text("¡La información de \(comingSoonName) estará disponible próximamente!")
            }
            .sheet(isPresented: $showWasteSheet) {
                WasteFilterSheet(
                    selectedWaste: $selectedWaste,
                    onComingSoon: { name in
                        comingSoonName = name
                        showComingSoon = true
                    }
                )
                .presentationDetents([.fraction(0.55)])
                .presentationDragIndicator(.visible)
            }
        }
    }
}

// MARK: - Waste Filter Sheet
struct WasteFilterSheet: View {
    @Binding var selectedWaste: RecycleCenter.WasteType?
    let onComingSoon: (String) -> Void
    @Environment(\.dismiss) private var dismiss

    let columns = [GridItem(.flexible()), GridItem(.flexible()), GridItem(.flexible())]

    var body: some View {
        VStack(alignment: .leading, spacing: EKKOSpacing.md) {
            HStack {
                Text("Filtrar por residuo")
                    .font(.system(size: 20, weight: .bold, design: .rounded))
                    .foregroundColor(EKKOColors.textPrimary)
                Spacer()
                if selectedWaste != nil {
                    Button("Limpiar") { selectedWaste = nil }
                        .font(EKKOFonts.subheadline).foregroundColor(EKKOColors.primary)
                }
            }
            .padding(.horizontal, EKKOSpacing.horizontalPadding)
            .padding(.top, EKKOSpacing.lg)

            LazyVGrid(columns: columns, spacing: EKKOSpacing.sm) {
                ForEach(RecycleCenter.WasteType.allCases, id: \.self) { waste in
                    Button {
                        if waste.isAvailable {
                            selectedWaste = selectedWaste == waste ? nil : waste
                            dismiss()
                        } else {
                            onComingSoon(waste.rawValue)
                            dismiss()
                        }
                    } label: {
                        VStack(spacing: 6) {
                            ZStack {
                                Circle()
                                    .fill(selectedWaste == waste ? waste.color : waste.color.opacity(0.12))
                                    .frame(width: 52, height: 52)
                                Image(systemName: waste.iconName)
                                    .font(.system(size: 22, weight: .medium))
                                    .foregroundColor(selectedWaste == waste ? .white : waste.color)
                            }
                            Text(waste.rawValue)
                                .font(EKKOFonts.caption).fontWeight(.semibold)
                                .foregroundColor(EKKOColors.textPrimary)
                                .multilineTextAlignment(.center)
                            Text(waste.isAvailable ? " " : "Próximo")
                                .font(.system(size: 9, weight: .medium))
                                .foregroundColor(EKKOColors.textSecondary)
                        }
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, EKKOSpacing.sm)
                        .background(
                            RoundedRectangle(cornerRadius: EKKORadius.md)
                                .fill(selectedWaste == waste ? waste.color.opacity(0.08) : EKKOColors.cardBg)
                                .overlay(
                                    RoundedRectangle(cornerRadius: EKKORadius.md)
                                        .strokeBorder(selectedWaste == waste ? waste.color : Color.clear, lineWidth: 1.5)
                                )
                        )
                        .opacity(waste.isAvailable ? 1.0 : 0.5)
                    }
                    .buttonStyle(.plain)
                }
            }
            .padding(.horizontal, EKKOSpacing.horizontalPadding)

            Spacer()
        }
        .background(EKKOColors.beige.ignoresSafeArea())
    }
}

// MARK: - Map Pin
struct MapPinView: View {
    let center: RecycleCenter
    var body: some View {
        ZStack {
            Circle().fill(center.iconColor).frame(width: 36, height: 36)
            Image(systemName: center.iconName)
                .font(.system(size: 16, weight: .bold)).foregroundColor(.white)
        }
        .shadow(radius: 3)
    }
}

// MARK: - Filter Chip tienda
struct CenterFilterChip: View {
    let label: String; let color: Color; let isSelected: Bool; let action: () -> Void
    var body: some View {
        Button(action: action) {
            Text(label).font(EKKOFonts.subheadline).fontWeight(.semibold)
                .foregroundColor(isSelected ? .white : color)
                .padding(.horizontal, EKKOSpacing.md).padding(.vertical, 8)
                .background(isSelected ? color : color.opacity(0.1))
                .clipShape(Capsule())
        }.buttonStyle(.plain)
    }
}

// MARK: - Center Row
struct CenterRow: View {
    let center: RecycleCenter

    private func openInMaps() {
        let mapItem = MKMapItem(placemark: MKPlacemark(coordinate: center.coordinate))
        mapItem.name = center.name
        mapItem.openInMaps(launchOptions: [
            MKLaunchOptionsDirectionsModeKey: MKLaunchOptionsDirectionsModeDriving
        ])
    }

    var body: some View {
        Button(action: openInMaps) {
            HStack(spacing: EKKOSpacing.md) {
                ZStack {
                    RoundedRectangle(cornerRadius: EKKORadius.sm)
                        .fill(center.iconColor.opacity(0.12)).frame(width: 44, height: 44)
                    Image(systemName: center.iconName)
                        .font(.system(size: 20, weight: .medium)).foregroundColor(center.iconColor)
                }
                VStack(alignment: .leading, spacing: 4) {
                    Text(center.name)
                        .font(EKKOFonts.headline).foregroundColor(EKKOColors.textPrimary)
                    Text("\(center.address) · \(center.hours)")
                        .font(EKKOFonts.caption).foregroundColor(EKKOColors.textSecondary)
                    HStack(spacing: 4) {
                        ForEach(center.acceptedWastes, id: \.self) { waste in
                            HStack(spacing: 3) {
                                Image(systemName: waste.iconName)
                                    .font(.system(size: 9, weight: .semibold))
                                Text(waste.rawValue)
                                    .font(.system(size: 10, weight: .semibold))
                            }
                            .foregroundColor(waste.color)
                            .padding(.horizontal, 6).padding(.vertical, 3)
                            .background(waste.color.opacity(0.12))
                            .clipShape(Capsule())
                        }
                    }
                }
                Spacer()
                VStack(spacing: 2) {
                    Text(center.distance)
                        .font(.system(size: 15, weight: .bold, design: .rounded))
                        .foregroundColor(EKKOColors.primary)
                    Image(systemName: "arrow.triangle.turn.up.right.circle.fill")
                        .font(.system(size: 18))
                        .foregroundColor(EKKOColors.primary.opacity(0.5))
                }
            }
            .padding(EKKOSpacing.md).ekkoCard()
        }
        .buttonStyle(.plain)
    }
}

#Preview { MapView() }
