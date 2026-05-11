import SwiftUI

struct EKKORiskItem: Identifiable {
    let id = UUID()
    let level: RiskLevel
    let title: String
    let trigger: String
    let description: String
    let affects: String

    enum RiskLevel: String {
        case critico       = "Crítico"
        case alto          = "Alto"
        case medio         = "Medio"
        case recomendacion = "Recomendación"

        var color: Color {
            switch self {
            case .critico:       return Color(hex: "#E53935")
            case .alto:          return Color(hex: "#FB8C00")
            case .medio:         return Color(hex: "#F9A825")
            case .recomendacion: return Color(hex: "#1565C0")
            }
        }
        var bgColor: Color {
            switch self {
            case .critico:       return Color("ekko-riskCriticoBg")
            case .alto:          return Color("ekko-riskAltoBg")
            case .medio:         return Color("ekko-riskMedioBg")
            case .recomendacion: return Color("ekko-riskRecomBg")
            }
        }
        var icon: String {
            switch self {
            case .critico:       return "exclamationmark.circle.fill"
            case .alto:          return "exclamationmark.triangle.fill"
            case .medio:         return "exclamationmark.circle.fill"
            case .recomendacion: return "lightbulb.fill"
            }
        }
    }
}

struct EKKONewUseItem: Identifiable {
    let id = UUID()
    let icon: String
    let title: String
    let description: String
    let iconColor: Color
    let iconBg: Color
}

struct EKKOStatItem: Identifiable {
    let id = UUID()
    let value: String
    let label: String
}

struct EKKORiskRow: View {
    let risk: EKKORiskItem
    @State private var isExpanded = false

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            HStack(alignment: .top, spacing: 10) {
                HStack(spacing: 4) {
                    Image(systemName: risk.level.icon)
                        .font(.system(size: 10))
                    Text(risk.level.rawValue)
                        .font(.system(size: 12, weight: .semibold))
                }
                .foregroundColor(risk.level.color)
                .padding(.horizontal, 8)
                .padding(.vertical, 4)
                .background(risk.level.bgColor)
                .clipShape(Capsule())

                VStack(alignment: .leading, spacing: 2) {
                    Text(risk.title)
                        .font(.system(size: 15, weight: .semibold))
                        .foregroundColor(EKKOColors.textPrimary)
                    Text(risk.trigger)
                        .font(.system(size: 13))
                        .foregroundColor(EKKOColors.textSecondary)
                        .fixedSize(horizontal: false, vertical: true)
                }

                Spacer()

                Button {
                    withAnimation(.spring(response: 0.35, dampingFraction: 0.8)) {
                        isExpanded.toggle()
                    }
                } label: {
                    Image(systemName: isExpanded ? "chevron.up" : "chevron.down")
                        .font(.system(size: 13, weight: .medium))
                        .foregroundColor(EKKOColors.textSecondary)
                        .frame(width: 32, height: 32)
                        .background(EKKOColors.background)
                        .clipShape(Circle())
                }
                .buttonStyle(.plain)
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 14)

            if isExpanded {
                VStack(alignment: .leading, spacing: 14) {
                    Divider().padding(.horizontal, 16)
                    HStack(alignment: .top, spacing: 12) {
                        Image(systemName: "waveform.path.ecg")
                            .font(.system(size: 15))
                            .foregroundColor(EKKOColors.textSecondary)
                            .frame(width: 20)
                            .padding(.top, 2)
                        Text(risk.description)
                            .font(.system(size: 14))
                            .foregroundColor(EKKOColors.textPrimary)
                            .fixedSize(horizontal: false, vertical: true)
                    }
                    if !risk.affects.isEmpty {
                        HStack(alignment: .top, spacing: 12) {
                            Image(systemName: "figure.stand")
                                .font(.system(size: 15))
                                .foregroundColor(EKKOColors.textSecondary)
                                .frame(width: 20)
                                .padding(.top, 2)
                            Text("Afecta: \(risk.affects)")
                                .font(.system(size: 13))
                                .foregroundColor(EKKOColors.textSecondary)
                                .fixedSize(horizontal: false, vertical: true)
                        }
                    }
                }
                .padding(.horizontal, 16)
                .padding(.bottom, 16)
                .transition(.opacity.combined(with: .move(edge: .top)))
            }
        }
    }
}

struct EKKOInfoView: View {
    let material: String

    var isAluminio: Bool { material.lowercased().contains("aluminio") }

    var materialTitle: String {
        isAluminio ? "Aluminio" : "Plástico PET #1 (PETE)"
    }
    var materialSubtitle: String {
        isAluminio ? "Metal reciclable indefinidamente" : "Polietileno tereftalato · Uso único"
    }

    var risks: [EKKORiskItem] {
        isAluminio ? [
            EKKORiskItem(level: .alto, title: "Cortes por bordes",
                     trigger: "Al manipular latas dañadas o abiertas",
                     description: "Los bordes cortados de las latas pueden causar laceraciones profundas. Siempre aplasta con cuidado antes de reciclar.",
                     affects: "Piel, Sistema circulatorio"),
            EKKORiskItem(level: .medio, title: "Revestimiento BPA",
                     trigger: "Latas con recubrimiento interno antiguo",
                     description: "Algunas latas tienen recubrimiento interno con BPA, un disruptor endócrino que puede migrar al contenido con calor o acidez.",
                     affects: "Sistema hormonal, Sistema reproductivo"),
            EKKORiskItem(level: .recomendacion, title: "Aplasta antes de reciclar",
                     trigger: "Para optimizar espacio en contenedores",
                     description: "Aplasta la lata antes de depositarla. Ocupa menos espacio y facilita el proceso de reciclaje industrial.",
                     affects: ""),
        ] : [
            EKKORiskItem(level: .critico, title: "Microplásticos al reusar",
                     trigger: "Al rellenar la botella varias veces o exponerla al sol",
                     description: "Las microfisuras liberan partículas de plástico que se acumulan en sangre, pulmones y placenta.",
                     affects: "Sistema circulatorio, Pulmones, Sistema reproductivo"),
            EKKORiskItem(level: .alto, title: "Antimonio (Sb)",
                     trigger: "Exposición al calor mayor a 60°C o luz solar directa",
                     description: "El antimonio es un posible carcinógeno. Migra al líquido y se asocia a náuseas, dolores de cabeza e irritación ocular.",
                     affects: "Sistema digestivo, Ojos, Sistema respiratorio"),
            EKKORiskItem(level: .medio, title: "Acetaldehído",
                     trigger: "Almacenamiento prolongado a temperatura ambiente",
                     description: "Altera el sabor del agua. En altas concentraciones puede causar irritación gastrointestinal.",
                     affects: "Sistema digestivo"),
            EKKORiskItem(level: .recomendacion, title: "Uso único",
                     trigger: "Para minimizar riesgos de migración química",
                     description: "Úsala una sola vez y recíclala. Si necesitas reusar botellas, elige recipientes de acero inoxidable o vidrio.",
                     affects: ""),
        ]
    }

    var newUses: [EKKONewUseItem] {
        isAluminio ? [
            EKKONewUseItem(icon: "pencil", title: "Portaplumas",
                       description: "Córtala a la mitad y úsala como organizador de escritorio",
                       iconColor: EKKOColors.primary, iconBg: EKKOColors.accentSoft),
            EKKONewUseItem(icon: "flame", title: "Vela decorativa",
                       description: "Limpia bien y úsala como molde para velas de cera de soya",
                       iconColor: EKKOColors.primary, iconBg: EKKOColors.accentSoft),
        ] : [
            EKKONewUseItem(icon: "drop", title: "Regadera DIY",
                       description: "Perfora la tapa con aguja caliente y úsala para regar plantas delicadas",
                       iconColor: EKKOColors.primary, iconBg: EKKOColors.accentSoft),
            EKKONewUseItem(icon: "leaf", title: "Mini invernadero",
                       description: "Corta la base y cubre brotes pequeños para mantener humedad",
                       iconColor: EKKOColors.primary, iconBg: EKKOColors.accentSoft),
        ]
    }

    var stats: [EKKOStatItem] {
        isAluminio ? [
            EKKOStatItem(value: "∞",       label: "Reciclajes"),
            EKKOStatItem(value: "80 años", label: "Degradación"),
            EKKOStatItem(value: "95%",     label: "Ahorro energía"),
        ] : [
            EKKOStatItem(value: "1 vez",    label: "Uso máximo"),
            EKKOStatItem(value: "400 años", label: "Degradación"),
            EKKOStatItem(value: "70°C",     label: "Temp. crítica"),
        ]
    }

    var gravesCount: Int {
        risks.filter { $0.level == .critico || $0.level == .alto }.count
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 0) {

                // Handle + título
                VStack(spacing: 0) {
                    RoundedRectangle(cornerRadius: 3)
                        .fill(Color.secondary.opacity(0.4))
                        .frame(width: 40, height: 5)
                        .padding(.top, 12)
                        .padding(.bottom, 4)
                    Text("Desliza hacia abajo para volver")
                        .font(.system(size: 12))
                        .foregroundColor(EKKOColors.textSecondary)
                        .padding(.bottom, 16)
                    Divider()
                    HStack(spacing: 14) {
                        ZStack {
                            Circle()
                                .fill(EKKOColors.accentSoft)
                                .frame(width: 48, height: 48)
                            Image(systemName: isAluminio ? "cylinder.fill" : "drop.fill")
                                .font(.system(size: 20))
                                .foregroundColor(EKKOColors.primary)
                        }
                        VStack(alignment: .leading, spacing: 2) {
                            Text(materialTitle)
                                .font(.system(size: 20, weight: .bold, design: .rounded))
                                .foregroundColor(EKKOColors.textPrimary)
                            Text(materialSubtitle)
                                .font(.system(size: 13))
                                .foregroundColor(EKKOColors.textSecondary)
                        }
                        Spacer()
                        HStack(spacing: 4) {
                            Image(systemName: "arrow.3.trianglepath").font(.system(size: 11))
                            Text("Reciclable").font(.system(size: 12, weight: .semibold))
                        }
                        .foregroundColor(EKKOColors.success)
                        .padding(.horizontal, 10).padding(.vertical, 6)
                        .background(EKKOColors.accentSoft)
                        .clipShape(Capsule())
                    }
                    .padding(.horizontal, 20).padding(.vertical, 16)
                }
                .frame(maxWidth: .infinity)
                .background(EKKOColors.cardBg)
                ekkoRiskSection
                ekkoNewUsesSection

                ekkoStatsSection

                Spacer(minLength: 40)
            }
        }
        .background(EKKOColors.beige.ignoresSafeArea())
    }

    private var ekkoRiskSection: some View {
        VStack(alignment: .leading, spacing: 0) {
            Text("RIESGOS PARA LA SALUD")
                .font(.system(size: 11, weight: .semibold))
                .foregroundColor(EKKOColors.textSecondary)
                .padding(.horizontal, 20).padding(.top, 24).padding(.bottom, 12)
            VStack(spacing: 0) {
                HStack {
                    Image(systemName: "cross.case.fill")
                        .foregroundColor(EKKOColors.danger)
                        .font(.system(size: 16))
                    Text("Riesgos para la salud")
                        .font(.system(size: 17, weight: .bold))
                        .foregroundColor(EKKOColors.textPrimary)
                    Spacer()
                    Text("\(gravesCount) graves")
                        .font(.system(size: 13, weight: .semibold))
                        .foregroundColor(EKKOColors.danger)
                        .padding(.horizontal, 10).padding(.vertical, 4)
                        .background(EKKOColors.danger.opacity(0.1))
                        .clipShape(Capsule())
                }
                .padding(.horizontal, 16).padding(.vertical, 16)
                Divider().padding(.horizontal, 16)
                ForEach(risks) { risk in
                    EKKORiskRow(risk: risk)
                    if risk.id != risks.last?.id { Divider().padding(.horizontal, 16) }
                }
            }
            .background(EKKOColors.cardBg)
            .clipShape(RoundedRectangle(cornerRadius: 20))
            .shadow(color: Color.primary.opacity(0.05), radius: 8, x: 0, y: 2)
            .padding(.horizontal, 20)
        }
    }

    private var ekkoNewUsesSection: some View {
        VStack(alignment: .leading, spacing: 0) {
            Text("DALE UN NUEVO USO")
                .font(.system(size: 11, weight: .semibold))
                .foregroundColor(EKKOColors.textSecondary)
                .padding(.horizontal, 20).padding(.top, 28).padding(.bottom, 12)
            VStack(spacing: 0) {
                HStack(spacing: 10) {
                    ZStack {
                        Circle()
                            .fill(Color(hex: "#FFF3E0"))
                            .frame(width: 40, height: 40)
                        Image(systemName: "lightbulb.fill")
                            .foregroundColor(Color(hex: "#FB8C00"))
                            .font(.system(size: 18))
                    }
                    Text("Dale un nuevo uso")
                        .font(.system(size: 17, weight: .bold))
                        .foregroundColor(EKKOColors.textPrimary)
                    Spacer()
                }
                .padding(.horizontal, 16).padding(.vertical, 16)
                Divider().padding(.horizontal, 16)
                ForEach(newUses) { item in
                    HStack(spacing: 12) {
                        ZStack {
                            Circle().fill(item.iconBg).frame(width: 36, height: 36)
                            Image(systemName: item.icon).foregroundColor(item.iconColor).font(.system(size: 15))
                        }
                        VStack(alignment: .leading, spacing: 2) {
                            Text(item.title)
                                .font(.system(size: 15, weight: .semibold))
                                .foregroundColor(EKKOColors.textPrimary)
                            Text(item.description)
                                .font(.system(size: 13))
                                .foregroundColor(EKKOColors.textSecondary)
                        }
                        Spacer()
                    }
                    .padding(.horizontal, 16).padding(.vertical, 14)
                    if item.id != newUses.last?.id { Divider().padding(.horizontal, 16) }
                }
            }
            .background(EKKOColors.cardBg)
            .clipShape(RoundedRectangle(cornerRadius: 20))
            .shadow(color: Color.primary.opacity(0.05), radius: 8, x: 0, y: 2)
            .padding(.horizontal, 20)
        }
    }

    private var ekkoStatsSection: some View {
        VStack(alignment: .leading, spacing: 0) {
            Text("DATOS DEL MATERIAL")
                .font(.system(size: 11, weight: .semibold))
                .foregroundColor(EKKOColors.textSecondary)
                .padding(.horizontal, 20).padding(.top, 28).padding(.bottom, 12)
            HStack(spacing: 12) {
                ForEach(stats) { stat in
                    VStack(spacing: 4) {
                        Text(stat.value)
                            .font(.system(size: 20, weight: .bold, design: .rounded))
                            .foregroundColor(EKKOColors.textPrimary)
                        Text(stat.label)
                            .font(.system(size: 12))
                            .foregroundColor(EKKOColors.textSecondary)
                    }
                    .frame(maxWidth: .infinity).padding(.vertical, 16)
                    .background(EKKOColors.cardBg)
                    .clipShape(RoundedRectangle(cornerRadius: 16))
                    .shadow(color: Color.primary.opacity(0.05), radius: 6, x: 0, y: 2)
                }
            }
            .padding(.horizontal, 20)
        }
    }
}

#Preview {
    EKKOInfoView(material: "Lata de Aluminio")
}
