
import AppIntents
import SwiftUI


struct ScanearResiduoIntent: AppIntent {

    static var title: LocalizedStringResource = "Escanear un residuo"
    static var description = IntentDescription(
        "Abre EKKO en el escáner para identificar si tu residuo es reciclable y cómo tratarlo."
    )

    // Frase de ejemplo que Siri sugiere al usuario
    static var openAppWhenRun: Bool = true

    @MainActor
    func perform() async throws -> some IntentResult {
        AppState.shared.navigateTo(tab: .scan)
        return .result()
    }
}

// ╔══════════════════════════════════════════════════════════════════════════╗
// ║  2. INTENT — Encontrar centro de acopio cercano                         ║
// ╚══════════════════════════════════════════════════════════════════════════╝

/// Abre EKKO en el mapa de centros de acopio para que el usuario
/// encuentre dónde llevar su residuo.
struct EncontrarCentroAcopioIntent: AppIntent {

    static var title: LocalizedStringResource = "Encontrar centro de acopio"
    static var description = IntentDescription(
        "Abre EKKO en el mapa para encontrar el centro de reciclaje o acopio más cercano a ti."
    )

    static var openAppWhenRun: Bool = true

    @MainActor
    func perform() async throws -> some IntentResult {
        AppState.shared.navigateTo(tab: .map)
        return .result()
    }
}

// ╔══════════════════════════════════════════════════════════════════════════╗
// ║  3. INTENT — Información de material (PET o Aluminio)                   ║
// ╚══════════════════════════════════════════════════════════════════════════╝

/// Enum que representa los materiales disponibles en la vista Info.
/// Se conforma a AppEnum para que Siri pueda presentarlo como opción.
enum MaterialEKKO: String, AppEnum {
    case pet       = "PET"
    case aluminio  = "Aluminio"

    static var typeDisplayRepresentation: TypeDisplayRepresentation = "Material"
    static var caseDisplayRepresentations: [MaterialEKKO: DisplayRepresentation] = [
        .pet:      DisplayRepresentation(title: "PET (plástico)",
                                         subtitle: "Botellas, envases, empaques plásticos"),
        .aluminio: DisplayRepresentation(title: "Aluminio",
                                         subtitle: "Latas de refresco, cerveza y energéticas"),
    ]
}

/// Abre EKKO en la sección de información del material elegido.
struct InfoMaterialIntent: AppIntent {

    static var title: LocalizedStringResource = "Ver información de un material"
    static var description = IntentDescription(
        "Abre EKKO en la sección de información del material que elijas (PET o Aluminio)."
    )

    static var openAppWhenRun: Bool = true

    /// Parámetro que Siri le pregunta al usuario si no lo especifica.
    @Parameter(title: "Material", description: "¿Sobre qué material quieres saber más?")
    var material: MaterialEKKO

    @MainActor
    func perform() async throws -> some IntentResult {
        switch material {
        case .pet:
            AppState.shared.navigateTo(tab: .info, material: .pet)
        case .aluminio:
            AppState.shared.navigateTo(tab: .info, material: .latas)
        }
        return .result()
    }
}

// ╔══════════════════════════════════════════════════════════════════════════╗
// ║  4. App Shortcuts — frases que Siri reconoce SIN configuración previa   ║
// ╚══════════════════════════════════════════════════════════════════════════╝

/// Declara los App Shortcuts para que Siri los sugiera automáticamente.
/// El usuario puede activarlos diciendo las frases de ejemplo sin necesidad
/// de crear un atajo en la app Atajos.
struct EKKOAppShortcuts: AppShortcutsProvider {

    static var appShortcuts: [AppShortcut] {

        // -- Escanear residuo --
        AppShortcut(
            intent: ScanearResiduoIntent(),
            phrases: [
                "Escanea esta lata con\(.applicationName)",
                "Escanear basura con \(.applicationName)",
                "Identificar residuo en \(.applicationName)", //esto se usa en la presenta
                "Abrir escáner de \(.applicationName)",
            ],
            shortTitle: "Escanear residuo",
            systemImageName: "camera.viewfinder"
        )

        // -- Centro de acopio --
        AppShortcut(
            intent: EncontrarCentroAcopioIntent(),
            phrases: [
                "Encontrar centro de acopio con \(.applicationName)",
                "Dónde reciclar con \(.applicationName)",
                "Centro de reciclaje en \(.applicationName)",
                "Mapa de acopio en \(.applicationName)",
            ],
            shortTitle: "Centro de acopio",
            systemImageName: "location.fill"
        )

        // -- Información de material --
        AppShortcut(
            intent: InfoMaterialIntent(),
            phrases: [
                "Info de \(\.$material) en \(.applicationName)",
                "Información sobre \(\.$material) en \(.applicationName)",
                "Qué es \(\.$material) en \(.applicationName)",
            ],
            shortTitle: "Info de material",
            systemImageName: "magnifyingglass"
        )
    }
}
