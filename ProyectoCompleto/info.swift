import SwiftUI

struct PlasticType: Identifiable, Equatable {
    let id: Int
    let label: String
    let examples: [String]
    let healthRisks: [HealthRisk]
    let repurposeIdeas: [RepurposeIdea]
    static func == (lhs: PlasticType, rhs: PlasticType) -> Bool { lhs.id == rhs.id }
}

struct HealthRisk: Identifiable {
    let id = UUID()
    let level: RiskLevel
    let title: String
    let description: String
    let consequence: String
    let affectedSystems: String

    enum RiskLevel: String {
        case critico = "critico"
        case alto = "alto"
        case medio = "medio"
        case recomendacion = "recomendacion"

        var displayName: String {
            switch self {
            case .critico:       return L("risk_critical")
            case .alto:          return L("risk_high")
            case .medio:         return L("risk_medium")
            case .recomendacion: return L("risk_tip")
            }
        }


        var color: Color {
            switch self {
            case .critico:        return Color(hex: "#B71C1C")
            case .alto:           return EKKOColors.danger
            case .medio:          return EKKOColors.warning
            case .recomendacion:  return Color(hex: "#1565C0")
            }
        }
        var bgColor: Color { color.opacity(0.1) }
        var icon: String {
            switch self {
            case .critico:        return "exclamationmark.octagon.fill"
            case .alto:           return "exclamationmark.triangle.fill"
            case .medio:          return "exclamationmark.circle.fill"
            case .recomendacion:  return "lightbulb.fill"
            }
        }
        var sortOrder: Int {
            switch self {
            case .critico:        return 0
            case .alto:           return 1
            case .medio:          return 2
            case .recomendacion:  return 3
            }
        }
    }
}

struct RepurposeIdea: Identifiable {
    let id = UUID()
    let icon: String
    let title: String
    let description: String
}

struct CanType: Identifiable, Equatable {
    let id: Int
    let label: String
    let material: String
    let examples: [String]
    let healthRisks: [HealthRisk]
    let repurposeIdeas: [RepurposeIdea]
    static func == (lhs: CanType, rhs: CanType) -> Bool { lhs.id == rhs.id }
}

struct EKKOData {

    static var petTypes: [PlasticType] {
        let en = LanguageManager.shared.currentLanguage == "en"
        return [
            PlasticType(id: 1,
                label: "PET 1",
                examples: en ? ["Water bottles","Sodas","Juices","Cooking oil"] : ["Botellas de agua","Refrescos","Jugos","Aceite comestible"],
                healthRisks: [
                    HealthRisk(level: .critico,
                        title: en ? "Microplastics from reuse" : "Microplásticos al reusar",
                        description: en ? "Refilling the bottle multiple times or leaving it in the sun" : "Al rellenar la botella varias veces o exponerla al sol",
                        consequence: en ? "Micro-cracks release plastic particles that accumulate in blood, lungs and placenta. Studies detected them in human cardiac tissue." : "Las microfisuras liberan partículas de plástico que se acumulan en sangre, pulmones y placenta. Estudios las detectaron en tejido cardíaco humano.",
                        affectedSystems: en ? "Circulatory system, Lungs, Reproductive system" : "Sistema circulatorio, Pulmones, Sistema reproductivo"),
                    HealthRisk(level: .alto,
                        title: en ? "Antimony (Sb)" : "Antimonio (Sb)",
                        description: en ? "Exposure to heat above 60°C or direct sunlight" : "Exposición al calor mayor a 60°C o luz solar directa",
                        consequence: en ? "Antimony is a possible carcinogen. It migrates into liquid and is linked to nausea, headaches and eye irritation with repeated exposure." : "El antimonio es un posible carcinógeno. Migra al líquido y se asocia a náuseas, dolores de cabeza e irritación ocular con exposición repetida.",
                        affectedSystems: en ? "Digestive system, Eyes, Respiratory system" : "Sistema digestivo, Ojos, Sistema respiratorio"),
                    HealthRisk(level: .medio,
                        title: en ? "Acetaldehyde" : "Acetaldehído",
                        description: en ? "Prolonged storage at room temperature" : "Almacenamiento prolongado a temperatura ambiente",
                        consequence: en ? "Alters the taste of water. In high concentrations it may cause gastrointestinal irritation and its relation to cell damage is under study." : "Altera el sabor del agua. En altas concentraciones puede causar irritación gastrointestinal y se investiga su relación con daño celular.",
                        affectedSystems: en ? "Digestive system" : "Sistema digestivo"),
                    HealthRisk(level: .recomendacion,
                        title: en ? "Single use" : "Uso único",
                        description: en ? "To minimize chemical migration risks" : "Para minimizar riesgos de migración química",
                        consequence: en ? "Use it once and recycle it. If you need to reuse water bottles, choose stainless steel or glass containers." : "Úsala una sola vez y recíclala. Si necesitas reusar botellas de agua, elige recipientes de acero inoxidable o vidrio.",
                        affectedSystems: ""),
                ],
                repurposeIdeas: [
                    RepurposeIdea(icon: "drop", title: en ? "DIY watering can" : "Regadera DIY", description: en ? "Pierce the cap with a hot needle and use it to water delicate plants" : "Perfora la tapa con aguja caliente y úsala para regar plantas delicadas"),
                    RepurposeIdea(icon: "leaf", title: en ? "Mini greenhouse" : "Mini invernadero", description: en ? "Cut the base and cover small sprouts to retain moisture" : "Corta la base y cubre brotes pequeños para mantener humedad"),
                ]),

            PlasticType(id: 2,
                label: "PET 2",
                examples: en ? ["Milk","Detergents","Shampoo","Yogurt containers"] : ["Leche","Detergentes","Shampoo","Recipientes de yogurt"],
                healthRisks: [
                    HealthRisk(level: .medio,
                        title: en ? "Cross contamination" : "Contaminación cruzada",
                        description: en ? "Reusing containers that held detergents or chemicals for food storage" : "Reusar envases que contenían detergentes o químicos para guardar alimentos",
                        consequence: en ? "Surfactant and cleaner residues can contaminate food. Causes gastric irritation and mild poisoning." : "Residuos de surfactantes y químicos limpiadores pueden contaminar alimentos. Causa irritación gástrica e intoxicación leve.",
                        affectedSystems: en ? "Digestive system" : "Sistema digestivo"),
                    HealthRisk(level: .recomendacion,
                        title: en ? "One of the safest" : "Uno de los más seguros",
                        description: en ? "For normal use at room temperature" : "Para uso normal a temperatura ambiente",
                        consequence: en ? "HDPE is highly stable and does not release known chemicals under normal conditions. Easy to recycle at most collection centers." : "El HDPE es altamente estable y no libera químicos conocidos en condiciones normales. Reciclarlo es sencillo en la mayoría de centros de acopio.",
                        affectedSystems: ""),
                    HealthRisk(level: .recomendacion,
                        title: en ? "Don't mix uses" : "No mezclar usos",
                        description: en ? "Containers that held detergents or chemicals" : "Envases que contuvieron detergentes o químicos",
                        consequence: en ? "Don't reuse detergent containers for food even after washing. Surfactants remain in the plastic." : "No reutilices envases de detergente para guardar alimentos, aunque los laves. Los surfactantes quedan en el plástico.",
                        affectedSystems: ""),
                ],
                repurposeIdeas: [
                    RepurposeIdea(icon: "pencil", title: en ? "Desk organizer" : "Organizador de escritorio", description: en ? "Cut to size, sand the edges, paint or cover with fabric" : "Corta al tamaño deseado, lija los bordes, pinta o forra con tela"),
                    RepurposeIdea(icon: "paintbrush", title: en ? "Hanging planter" : "Maceta colgante", description: en ? "Pierce the base for drainage and hang with sturdy cord" : "Perfora la base para drenaje y cuélgalo con hilo resistente"),
                ]),

            PlasticType(id: 3,
                label: "PET 3 (PVC)",
                examples: en ? ["Pipes","Toys","Shower curtains","Electrical cables"] : ["Tuberías","Juguetes","Cortinas de baño","Cables eléctricos"],
                healthRisks: [
                    HealthRisk(level: .critico,
                        title: en ? "Phthalates — hormonal disruptors" : "Ftalatos — disruptores hormonales",
                        description: en ? "Prolonged contact, heating or burning the material" : "Contacto prolongado, calentamiento o quema del material",
                        consequence: en ? "Phthalates mimic estrogen and disrupt the endocrine system. Linked to infertility, early puberty and higher risk of hormonal cancers." : "Los ftalatos imitan al estrógeno y alteran el sistema endocrino. Asociados a infertilidad, pubertad precoz y mayor riesgo de cáncer hormonal.",
                        affectedSystems: en ? "Endocrine system, Reproductive system, Nervous system" : "Sistema endocrino, Sistema reproductivo, Sistema nervioso"),
                    HealthRisk(level: .critico,
                        title: en ? "Vinyl chloride (VCM)" : "Cloruro de vinilo (VCM)",
                        description: en ? "If PVC is burned or heated above 80°C" : "Si el PVC se quema o calienta por encima de 80°C",
                        consequence: en ? "VCM is a confirmed WHO carcinogen. Causes hepatic angiosarcoma (rare liver cancer) with chronic exposure." : "El VCM es un carcinógeno confirmado por la OMS. Causa angiosarcoma hepático (cáncer raro de hígado) con exposición crónica.",
                        affectedSystems: en ? "Liver, Lungs, Lymphatic system" : "Hígado, Pulmones, Sistema linfático"),
                    HealthRisk(level: .alto,
                        title: en ? "Lead and cadmium" : "Plomo y cadmio",
                        description: en ? "Old or low-quality PVC that degrades over time" : "PVC viejo o de baja calidad que se degrada con el tiempo",
                        consequence: en ? "Lead damages neurological development, especially in children. Cadmium is nephrotoxic and damages kidneys with chronic exposure." : "El plomo daña el desarrollo neurológico, especialmente en niños. El cadmio es nefrotóxico y daña los riñones con exposición crónica.",
                        affectedSystems: en ? "Nervous system, Kidneys, Brain" : "Sistema nervioso, Riñones, Cerebro"),
                    HealthRisk(level: .recomendacion,
                        title: en ? "Never incinerate or burn" : "No incinerar ni quemar",
                        description: en ? "When disposing of the material" : "Al deshacerse del material",
                        consequence: en ? "Never burn PVC. Take it to a recycling center specialized in construction plastics. Burning releases toxic dioxins." : "Nunca quemes PVC. Llévalo a un centro de reciclaje especializado en plásticos de construcción. La quema libera dioxinas tóxicas.",
                        affectedSystems: ""),
                ],
                repurposeIdeas: [
                    RepurposeIdea(icon: "xmark.circle", title: en ? "Avoid reusing at home" : "Evitar reusar en casa", description: en ? "Don't reuse PVC 3 for food. Take it to a specialized collection center." : "No reutilices PVC 3 para alimentos. Llévalo a un centro de acopio especializado"),
                ]),

            PlasticType(id: 4,
                label: "PET 4 (LDPE)",
                examples: en ? ["Supermarket bags","Plastic wrap","Ziploc bags","Squeeze bottles"] : ["Bolsas de supermercado","Film plástico","Bolsas Ziploc","Botellas exprimibles"],
                healthRisks: [
                    HealthRisk(level: .alto,
                        title: en ? "Microplastics in the food chain" : "Microplásticos en la cadena alimentaria",
                        description: en ? "Discarding bags without recycling them into the environment" : "Al desechar bolsas sin reciclar en el ambiente",
                        consequence: en ? "Bags fragment into microplastics that enter oceans and are ingested by fish and shellfish, returning to humans through food." : "Las bolsas se fragmentan en microplásticos que entran a océanos y son ingeridos por peces y mariscos, regresando a humanos en los alimentos.",
                        affectedSystems: en ? "Digestive system, Circulatory system" : "Sistema digestivo, Sistema circulatorio"),
                    HealthRisk(level: .medio,
                        title: en ? "Plasticizers when heated" : "Plastificantes al calentar",
                        description: en ? "Plastic wrap in direct contact with hot food or in microwaves" : "Film plástico en contacto directo con alimentos calientes o en microondas",
                        consequence: en ? "Can transfer plasticizer additives to food. Prefer glass or silicone for heating food." : "Puede transferir aditivos plastificantes al alimento. Prefiere vidrio o silicón para calentar comida.",
                        affectedSystems: en ? "Endocrine system, Digestive system" : "Sistema endocrino, Sistema digestivo"),
                    HealthRisk(level: .recomendacion,
                        title: en ? "Reuse before recycling" : "Reutiliza antes de reciclar",
                        description: en ? "Every bag you reuse prevents a new one" : "Cada bolsa que reutilizas evita una nueva",
                        consequence: en ? "Fold and keep clean bags to reuse for shopping. A supermarket bag can be reused dozens of times before recycling." : "Dobla y guarda las bolsas limpias para reusarlas. Una bolsa de supermercado puede reutilizarse decenas de veces antes de reciclarse.",
                        affectedSystems: ""),
                ],
                repurposeIdeas: [
                    RepurposeIdea(icon: "bag", title: en ? "Reusable bag" : "Bolsa reutilizable", description: en ? "Fold and keep bags to reuse on future shopping trips" : "Dobla y guarda las bolsas para reusarlas en compras futuras"),
                    RepurposeIdea(icon: "tshirt", title: en ? "Plastic yarn (plarn)" : "Hilo plástico (plarn)", description: en ? "Cut into strips and weave bags or durable mats" : "Corta en tiras y teje bolsas o tapetes resistentes"),
                ]),

            PlasticType(id: 5,
                label: "PET 5 (PP)",
                examples: en ? ["Bottle caps","Yogurt containers","Straws","Medical syringes"] : ["Tapas de botella","Envases de yogurt","Popotes","Jeringas médicas"],
                healthRisks: [
                    HealthRisk(level: .medio,
                        title: en ? "Nanoparticles from straws with hot drinks" : "Nanopartículas en popotes con bebidas calientes",
                        description: en ? "Plastic straws used with coffee, tea or other hot drinks" : "Popotes de plástico usados con café, té u otras bebidas calientes",
                        consequence: en ? "2023 studies detected the release of millions of polypropylene nanoparticles into hot beverages. Prefer steel or bamboo straws." : "Estudios de 2023 detectaron liberación de millones de nanopartículas de polipropileno en bebidas calientes. Prefiere popotes de acero o bambú.",
                        affectedSystems: en ? "Digestive system, Respiratory system" : "Sistema digestivo, Sistema respiratorio"),
                    HealthRisk(level: .recomendacion,
                        title: en ? "Safest for food contact" : "El más seguro para alimentos",
                        description: en ? "For correct use at normal temperature or in microwaves" : "Para uso correcto a temperatura normal o en microondas",
                        consequence: en ? "Polypropylene is highly stable. Does not release BPA or phthalates. It is the plastic approved for prolonged food contact and microwaves." : "El polipropileno es altamente estable. No libera BPA ni ftalatos. Es el plástico aprobado para contacto prolongado con alimentos y microondas.",
                        affectedSystems: ""),
                    HealthRisk(level: .recomendacion,
                        title: en ? "Collect caps for recycling" : "Colecta tapas para reciclaje",
                        description: en ? "PP caps are highly recyclable" : "Las tapas de PP son altamente reciclables",
                        consequence: en ? "Many organizations collect PET 5 caps to melt and create new items. Find collection points in your city." : "Muchas organizaciones colectan tapas de PET 5 para fundirlas y crear objetos nuevos. Busca puntos de recolección en tu ciudad.",
                        affectedSystems: ""),
                ],
                repurposeIdeas: [
                    RepurposeIdea(icon: "circle.grid.3x3", title: en ? "Cap art" : "Arte con tapitas", description: en ? "Collect colorful caps and create mosaics, paintings or mandalas" : "Colecta tapas de colores y crea mosaicos, cuadros o mandalas"),
                    RepurposeIdea(icon: "paintpalette", title: en ? "Cap mats" : "Tapetes de tapitas", description: en ? "Join caps with sturdy thread to create a decorative mat" : "Une tapas con hilo resistente para crear un tapete decorativo"),
                ]),

            PlasticType(id: 6,
                label: "PET 6 (PS/Unicel)",
                examples: en ? ["Styrofoam / EPS","Disposable cups and plates","Meat trays","Egg cartons"] : ["Unicel / EPS","Vasos y platos desechables","Charolas de carne","Cajas de huevo"],
                healthRisks: [
                    HealthRisk(level: .critico,
                        title: en ? "Styrene — neurotoxin" : "Estireno — neurotóxico",
                        description: en ? "Contact with hot, acidic or fatty foods in PS containers" : "Contacto con alimentos calientes, ácidos o grasos en recipiente PS",
                        consequence: en ? "Styrene is a possible carcinogen (Group 2A, IARC). Affects the central nervous system: fatigue, memory loss and concentration issues with repeated exposure." : "El estireno es posible carcinógeno (Grupo 2A, IARC). Afecta el sistema nervioso central: fatiga, pérdida de memoria y problemas de concentración con exposición repetida.",
                        affectedSystems: en ? "Central nervous system, Brain, Liver" : "Sistema nervioso central, Cerebro, Hígado"),
                    HealthRisk(level: .alto,
                        title: en ? "Accelerated migration in microwaves" : "Migración acelerada en microondas",
                        description: en ? "Heating food inside styrofoam containers" : "Calentar comida dentro del recipiente de unicel",
                        consequence: en ? "Heat accelerates styrene migration into food up to 25 times more than at room temperature. Never heat food in styrofoam." : "El calor acelera la migración de estireno al alimento hasta 25 veces más que a temperatura ambiente. Nunca calientes comida en unicel.",
                        affectedSystems: en ? "Digestive system, Nervous system" : "Sistema digestivo, Sistema nervioso"),
                    HealthRisk(level: .alto,
                        title: en ? "Hot drinks in PS cups" : "Bebidas calientes en vasos PS",
                        description: en ? "Coffee, tea or any hot drink served in a styrofoam cup" : "Café, té o cualquier bebida caliente servida en vaso de unicel",
                        consequence: en ? "The combination of heat and fat is the main migration vector. Studies found styrene in coffee served in PS cups." : "La combinación de calor y grasa es el principal vector de migración. Estudios encontraron estireno en el café servido en vasos PS.",
                        affectedSystems: en ? "Digestive system, Nervous system" : "Sistema digestivo, Sistema nervioso"),
                    HealthRisk(level: .recomendacion,
                        title: en ? "Avoid styrofoam for hot food" : "Evita unicel para alimentos calientes",
                        description: en ? "Whenever possible" : "Siempre que sea posible",
                        consequence: en ? "Bring your own glass or steel container when ordering takeout. Reduces exposure and generates less waste." : "Lleva tu propio recipiente de vidrio o acero cuando pidas comida para llevar. Reduce exposición y genera menos residuo.",
                        affectedSystems: ""),
                ],
                repurposeIdeas: [
                    RepurposeIdea(icon: "cloud.snow", title: en ? "Pot insulator" : "Aislante para macetas", description: en ? "Use styrofoam blocks as a drainage layer at the bottom of large pots" : "Usa bloques de unicel como capa de drenaje en el fondo de macetas grandes"),
                ]),

            PlasticType(id: 7,
                label: "PET 7 (Otros/PC)",
                examples: en ? ["Polycarbonate (PC)","Old baby bottles","Water jugs","Glasses"] : ["Policarbonato (PC)","Biberones viejos","Garrafones de agua","Gafas"],
                healthRisks: [
                    HealthRisk(level: .critico,
                        title: en ? "BPA — confirmed hormonal disruptor" : "BPA — disruptor hormonal confirmado",
                        description: en ? "Old, scratched or hot-water-exposed polycarbonate" : "Policarbonato viejo, rayado o expuesto a agua caliente",
                        consequence: en ? "BPA mimics estrogen. The WHO and FDA restricted its use in baby bottles. Linked to breast cancer, prostate cancer, type 2 diabetes and obesity." : "El BPA mimetiza al estrógeno. La OMS y la FDA restringieron su uso en biberones. Se asocia a cáncer de mama, próstata, diabetes tipo 2 y obesidad.",
                        affectedSystems: en ? "Endocrine system, Reproductive system, Immune system" : "Sistema endocrino, Sistema reproductivo, Sistema inmune"),
                    HealthRisk(level: .alto,
                        title: en ? "Dishwasher doubles BPA migration" : "Lavavajillas duplica la migración de BPA",
                        description: en ? "Washing PC containers in the dishwasher with hot water" : "Lavar recipientes PC en lavavajillas con agua caliente",
                        consequence: en ? "Hot water combined with alkaline detergents degrades polycarbonate and increases BPA release up to 55 times." : "El agua caliente combinada con detergentes alcalinos degrada el policarbonato y aumenta hasta 55 veces la liberación de BPA.",
                        affectedSystems: en ? "Endocrine system, Reproductive system" : "Sistema endocrino, Sistema reproductivo"),
                    HealthRisk(level: .alto,
                        title: en ? "Especially dangerous for babies" : "Especialmente peligroso en bebés",
                        description: en ? "PC baby bottles manufactured before 2012" : "Biberones de PC fabricados antes de 2012",
                        consequence: en ? "Babies metabolize BPA more slowly than adults. Linked to alterations in neurological development and the immune system." : "Los bebés metabolizan el BPA más lentamente que los adultos. Se asocia con alteraciones del desarrollo neurológico y del sistema inmune.",
                        affectedSystems: en ? "Nervous system, Immune system" : "Sistema nervioso, Sistema inmune"),
                    HealthRisk(level: .recomendacion,
                        title: en ? "Switch to glass or steel" : "Sustituye por vidrio o acero",
                        description: en ? "For reusable bottles and baby bottles" : "Para botellas reutilizables y biberones",
                        consequence: en ? "If you have PC jugs or baby bottles, replace them with glass or stainless steel versions. Always look for the 'BPA-free' label." : "Si tienes garrafones o biberones de PC, sustitúyelos por versiones de vidrio o acero inoxidable. Busca siempre la etiqueta 'BPA-free'.",
                        affectedSystems: ""),
                ],
                repurposeIdeas: [
                    RepurposeIdea(icon: "lamp.desk", title: en ? "Decorative lamp" : "Lámpara decorativa", description: en ? "PC bottles are durable and translucent — perfect as a lamp base" : "Las botellas PC son resistentes y translúcidas — perfectas como base de lámpara"),
                ]),
        ]
    }

    static var canTypes: [CanType] {
        let en = LanguageManager.shared.currentLanguage == "en"
        return [
            CanType(id: 1,
                label: en ? "Aluminum Can" : "Lata de Aluminio",
                material: en ? "Aluminum (Al)" : "Aluminio (Al)",
                examples: en ? ["Soda","Beer","Sparkling water","Energy drinks"] : ["Refresco","Cerveza","Agua mineral","Bebidas energéticas"],
                healthRisks: [
                    HealthRisk(level: .alto,
                        title: en ? "BPA in epoxy lining" : "BPA en recubrimiento epoxi",
                        description: en ? "Some brands still use BPA-based epoxy inside the can" : "Algunas marcas aún usan epoxi base BPA en el interior de la lata",
                        consequence: en ? "BPA from the lining can migrate into the contents, especially in acidic drinks like sodas or citrus juices. Look for 'BPA-free' cans." : "El BPA del recubrimiento puede migrar al contenido, especialmente en bebidas ácidas como refrescos o jugos cítricos. Busca latas con etiqueta 'BPA-free'.",
                        affectedSystems: en ? "Endocrine system, Reproductive system" : "Sistema endocrino, Sistema reproductivo"),
                    HealthRisk(level: .medio,
                        title: en ? "Aluminum migration in damaged cans" : "Migración de aluminio en lata dañada",
                        description: en ? "Hard impacts that break the inner lining" : "Golpes fuertes que rompen el recubrimiento interior",
                        consequence: en ? "Without the lining, aluminum migrates directly into the drink. Excess aluminum is linked to neurotoxicity and is a risk factor for Alzheimer's disease." : "Sin el recubrimiento, el aluminio migra directamente a la bebida. El aluminio en exceso se asocia a neurotoxicidad y es factor de riesgo en enfermedad de Alzheimer.",
                        affectedSystems: en ? "Nervous system, Brain" : "Sistema nervioso, Cerebro"),
                    HealthRisk(level: .medio,
                        title: en ? "Open can in the fridge" : "Lata abierta en refrigerador",
                        description: en ? "Storing the drink directly in the already-opened can" : "Guardar la bebida directamente en la lata ya abierta",
                        consequence: en ? "Exposed aluminum oxidizes and migrates 5 to 7 times faster into the liquid. A metallic taste is a sign of contamination." : "El aluminio expuesto al aire oxida y migra 5 a 7 veces más rápido al líquido. El sabor metálico es señal de contaminación.",
                        affectedSystems: en ? "Nervous system" : "Sistema nervioso"),
                    HealthRisk(level: .recomendacion,
                        title: en ? "Prefer BPA-free cans" : "Prefiere latas BPA-free",
                        description: en ? "When buying canned drinks" : "Al momento de comprar bebidas enlatadas",
                        consequence: en ? "More and more brands offer BPA-free cans. If you consume canned drinks frequently, check the label or look for glass alternatives." : "Cada vez más marcas ofrecen latas sin BPA. Si consumes bebidas enlatadas frecuentemente, revisa la etiqueta o busca alternativas en vidrio.",
                        affectedSystems: ""),
                    HealthRisk(level: .recomendacion,
                        title: en ? "Switch to glass if you don't finish it" : "Pasa a vidrio si no la terminas",
                        description: en ? "If you open a can and won't finish it right away" : "Si abres una lata y no la vas a terminar de inmediato",
                        consequence: en ? "Pour the contents into a covered glass container before refrigerating. Eliminates aluminum migration and better preserves flavor." : "Vierte el contenido en un recipiente de vidrio tapado antes de refrigerar. Elimina la migración de aluminio y conserva mejor el sabor.",
                        affectedSystems: ""),
                ],
                repurposeIdeas: [
                    RepurposeIdea(icon: "pencil", title: en ? "Pencil holder" : "Portalápices", description: en ? "Carefully sand the edges, paint or cover with washi tape" : "Lija los bordes con cuidado, pinta o forra con washi tape"),
                    RepurposeIdea(icon: "flame", title: en ? "Garden lantern" : "Farol de jardín", description: en ? "Fill with water, freeze, pierce patterns with a nail and place a candle inside" : "Llena con agua, congela, perfora patrones con clavo y coloca vela"),
                    RepurposeIdea(icon: "leaf", title: en ? "Mini planter" : "Maceta mini", description: en ? "Perfect for succulents — pierce the base for drainage" : "Perfecta para suculentas — perfora la base para drenaje"),
                ]),

            CanType(id: 2,
                label: en ? "Steel Can" : "Lata de Acero",
                material: en ? "Steel (Fe) + tin (Sn)" : "Acero (Fe) + estaño (Sn)",
                examples: en ? ["Canned beans","Tuna","Sauces","Preserves","Soups"] : ["Frijoles enlatados","Atún","Salsas","Conservas","Sopas"],
                healthRisks: [
                    HealthRisk(level: .critico,
                        title: "Clostridium botulinum",
                        description: en ? "Bulging, rusty, dented cans or past their expiration date" : "Latas abombadas, oxidadas, golpeadas o con fecha vencida",
                        consequence: en ? "Damaged cans can harbor botulinum toxin, the most lethal protein known. Causes progressive paralysis and can be fatal. Never consume from a bulging can." : "Las latas dañadas pueden albergar la toxina botulínica, la proteína más letal conocida. Causa parálisis progresiva y puede ser fatal. Nunca consumas de una lata abombada.",
                        affectedSystems: en ? "Nervous system, Muscular system, Respiratory system" : "Sistema nervioso, Sistema muscular, Sistema respiratorio"),
                    HealthRisk(level: .medio,
                        title: en ? "Tin migration in acidic preserves" : "Migración de estaño en conservas ácidas",
                        description: en ? "Tomato, fruit or citrus preserves stored for a long time" : "Conservas de tomate, frutas o cítricos almacenadas por tiempo prolongado",
                        consequence: en ? "Acid slowly dissolves the tin coating. High tin levels cause nausea, vomiting and abdominal cramps." : "El ácido disuelve lentamente el estaño del recubrimiento. Altos niveles de estaño causan náuseas, vómito y cólicos abdominales.",
                        affectedSystems: en ? "Digestive system" : "Sistema digestivo"),
                    HealthRisk(level: .medio,
                        title: en ? "Open can in the fridge" : "Lata abierta en refrigerador",
                        description: en ? "Storing food directly in the already-opened can" : "Guardar el alimento directamente en la lata ya abierta",
                        consequence: en ? "Tin and iron migrate into food faster as they oxidize. A metallic taste is a sign that contamination has already occurred." : "El estaño y el hierro migran al alimento con más velocidad al oxidarse. El sabor metálico es señal de que ya ocurrió contaminación.",
                        affectedSystems: en ? "Digestive system" : "Sistema digestivo"),
                    HealthRisk(level: .recomendacion,
                        title: en ? "Check before opening" : "Revisa antes de abrir",
                        description: en ? "Before consuming any canned preserve" : "Antes de consumir cualquier conserva enlatada",
                        consequence: en ? "Discard bulging, rusty, hissing or foul-smelling cans. Don't taste the contents to check — discard directly." : "Descarta latas abombadas, oxidadas por fuera, que silben al abrirse o que tengan mal olor. No pruebes el contenido para verificar — descártala directamente.",
                        affectedSystems: ""),
                    HealthRisk(level: .recomendacion,
                        title: en ? "Switch to glass when opening" : "Pasa a vidrio al abrir",
                        description: en ? "If you won't finish the contents immediately" : "Si no vas a terminar el contenido inmediatamente",
                        consequence: en ? "Transfer the contents to a glass or food-safe plastic container and refrigerate. Never store leftovers in the opened can." : "Transfiere el contenido a un recipiente de vidrio o plástico apto para alimentos y refrigera. Nunca guardes el sobrante en la lata abierta.",
                        affectedSystems: ""),
                ],
                repurposeIdeas: [
                    RepurposeIdea(icon: "paintbrush", title: en ? "Kitchen organizer" : "Organizador de cocina", description: en ? "Wash well, cover with kraft paper or spray paint for utensils" : "Lava bien, forra con papel kraft o pinta con spray para utensilios"),
                    RepurposeIdea(icon: "music.note", title: en ? "Percussion shaker" : "Shaker de percusión", description: en ? "Fill with rice grains or pebbles and seal the lid with silicone" : "Llena con granos de arroz o piedritas y sella la tapa con silicón"),
                    RepurposeIdea(icon: "lamp.desk", title: en ? "Industrial lamp" : "Lámpara industrial", description: en ? "Pierce geometric patterns and add an E14 LED bulb holder" : "Perfora patrones geométricos y añade un portalámparas LED E14"),
                ]),
        ]
    }

    static func search(_ query: String) -> SearchResult? {
        let q = query.lowercased().trimmingCharacters(in: .whitespaces)
        guard !q.isEmpty else { return nil }
        let petWithNumber = #"(?:pet|plástico|plastico)\s*([1-7])"#
        if let range = q.range(of: petWithNumber, options: .regularExpression) {
            let match = String(q[range])
            for pet in petTypes {
                if match.contains("\(pet.id)") {
                    return SearchResult(category: .pet, petID: pet.id, canID: nil, keepCategory: nil)
                }
            }
        }
        if let num = Int(q), (1...7).contains(num) {
            return SearchResult(category: .pet, petID: num, canID: nil, keepCategory: nil)
        }
        if q.contains("aluminio") || q.contains("aluminum") || q.contains("cerveza") || q.contains("beer") {
            return SearchResult(category: .latas, petID: nil, canID: 1, keepCategory: nil)
        }
        if q.contains("acero") || q.contains("steel") || q.contains("atún") || q.contains("tuna") || q.contains("frijol") || q.contains("bean") {
            return SearchResult(category: .latas, petID: nil, canID: 2, keepCategory: nil)
        }
        if q.count >= 4 {
            for pet in petTypes {
                for ex in pet.examples {
                    if ex.lowercased().contains(q) {
                        return SearchResult(category: .pet, petID: pet.id, canID: nil, keepCategory: nil)
                    }
                }
            }
        }
        if q == "pet" {
            return SearchResult(category: .pet, petID: nil, canID: nil, keepCategory: .pet)
        }
        if q.contains("lata") || q.contains("can") {
            return SearchResult(category: .latas, petID: nil, canID: nil, keepCategory: .latas)
        }
        return nil
    }

    struct SearchResult {
        let category: InfoView.MaterialCategory
        let petID: Int?
        let canID: Int?
        let keepCategory: InfoView.MaterialCategory?
    }
}

struct InfoView: View {
    @State private var searchText = ""
    @State private var selectedMaterial: MaterialCategory = .pet
    @State private var showComingSoon = false
    @State private var comingSoonName = ""
    @State private var selectedPET: PlasticType? = nil
    @State private var selectedCan: CanType? = nil
    @State private var categoryBeforeSearch: MaterialCategory? = nil
    @FocusState private var searchFocused: Bool
    @EnvironmentObject var appState: AppState
    @EnvironmentObject var languageManager: LanguageManager

    enum MaterialCategory: String, CaseIterable {
        case pet = "PET", latas = "Latas", vidrio = "Vidrio"
        case organicos = "Residuos Orgánicos", baterias = "Baterías", carton = "Cartón", electronico = "Electrónicos"
        var isAvailable: Bool { self == .pet || self == .latas }
    }

    var body: some View {
        let _ = languageManager.currentLanguage
        NavigationStack {
            ScrollView {
                VStack(spacing: EKKOSpacing.lg) {
                    HStack {
                        Text(L("info_title"))
                            .font(.system(size: 32, weight: .bold, design: .rounded))
                            .foregroundColor(EKKOColors.primary)
                        Spacer()
                    }
                    .padding(.horizontal, EKKOSpacing.horizontalPadding)
                    .padding(.top, EKKOSpacing.md)

                    HStack {
                        Image(systemName: "magnifyingglass")
                            .foregroundColor(searchText.isEmpty ? EKKOColors.textSecondary : EKKOColors.primary)
                        TextField(L("search_placeholder"), text: $searchText)
                            .font(EKKOFonts.body)
                            .focused($searchFocused)
                            .onChange(of: searchText) { newValue in
                                if newValue.isEmpty { clearSearch() } else { applySearch(newValue) }
                            }
                        if !searchText.isEmpty {
                            Button {
                                searchText = ""
                                searchFocused = false
                                clearSearch()
                            } label: {
                                Image(systemName: "xmark.circle.fill")
                                    .foregroundColor(EKKOColors.textSecondary)
                            }
                        }
                    }
                    .padding(EKKOSpacing.md)
                    .background(EKKOColors.cardBg)
                    .clipShape(RoundedRectangle(cornerRadius: EKKORadius.md))
                    .overlay(RoundedRectangle(cornerRadius: EKKORadius.md)
                        .strokeBorder(searchFocused ? EKKOColors.primary.opacity(0.5) : Color.clear, lineWidth: 1.5))
                    .padding(.horizontal, EKKOSpacing.horizontalPadding)

                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: EKKOSpacing.sm) {
                            ForEach(MaterialCategory.allCases, id: \.self) { cat in
                                FilterChip(label: cat.rawValue, isSelected: selectedMaterial == cat) {
                                    if cat.isAvailable {
                                        selectedMaterial = cat
                                        selectedPET = nil
                                        selectedCan = nil
                                        searchText = ""
                                        categoryBeforeSearch = nil
                                    } else {
                                        comingSoonName = cat.rawValue
                                        showComingSoon = true
                                    }
                                }
                            }
                        }
                        .padding(.horizontal, EKKOSpacing.horizontalPadding)
                    }

                    switch selectedMaterial {
                    case .pet:   PETSection(selectedPET: $selectedPET)
                    case .latas: LatasSection(selectedCan: $selectedCan)
                    default:     ComingSoonPlaceholder(material: selectedMaterial.rawValue)
                    }
                }
                .padding(.bottom, EKKOSpacing.xl)
            }
            .background(EKKOColors.beige.ignoresSafeArea())
            .navigationBarHidden(true)
            .onChange(of: appState.deepLinkMaterial) { _, material in
                guard let material else { return }
                switch material {
                case .pet:
                    selectedMaterial = .pet; selectedPET = nil; selectedCan = nil; searchText = ""
                case .latas:
                    selectedMaterial = .latas; selectedCan = nil; selectedPET = nil; searchText = ""
                }
                appState.deepLinkMaterial = nil
            }
            .alert(L("coming_soon_title"), isPresented: $showComingSoon) {
                Button(L("understood"), role: .cancel) {}
            } message: {
                Text(L("coming_soon_msg") + " \(comingSoonName)")
            }
        }
    }

    private func applySearch(_ query: String) {
        guard let result = EKKOData.search(query) else { return }
        if categoryBeforeSearch == nil { categoryBeforeSearch = selectedMaterial }
        withAnimation(.spring(response: 0.35, dampingFraction: 0.75)) {
            if let keep = result.keepCategory {
                selectedMaterial = keep; selectedPET = nil; selectedCan = nil; return
            }
            selectedMaterial = result.category
            if let pid = result.petID {
                selectedPET = EKKOData.petTypes.first { $0.id == pid }; selectedCan = nil
            } else if let cid = result.canID {
                selectedCan = EKKOData.canTypes.first { $0.id == cid }; selectedPET = nil
            } else {
                selectedPET = nil; selectedCan = nil
            }
        }
    }

    private func clearSearch() {
        withAnimation(.spring(response: 0.35, dampingFraction: 0.75)) {
            if let prev = categoryBeforeSearch { selectedMaterial = prev }
            selectedPET = nil; selectedCan = nil; categoryBeforeSearch = nil
        }
    }
}

struct PETSection: View {
    @Binding var selectedPET: PlasticType?
    var body: some View {
        VStack(spacing: EKKOSpacing.md) {
            SectionHeader(title: L("pet_types"))
            VStack(spacing: EKKOSpacing.sm) {
                ForEach(EKKOData.petTypes) { pet in
                    PETTypeRow(pet: pet, isSelected: selectedPET?.id == pet.id,
                        isCollapsed: selectedPET != nil && selectedPET?.id != pet.id) {
                        withAnimation(.spring(response: 0.35, dampingFraction: 0.75)) {
                            selectedPET = (selectedPET?.id == pet.id) ? nil : pet
                        }
                    }
                }
            }
            .padding(.horizontal, EKKOSpacing.horizontalPadding)

            if let pet = selectedPET {
                SectionHeader(title: L("health_risks"))
                DeepHealthCard(risks: pet.healthRisks)
                    .padding(.horizontal, EKKOSpacing.horizontalPadding)
                    .transition(.opacity.combined(with: .move(edge: .top)))
                SectionHeader(title: L("repurpose"))
                DynamicRepurposeCard(ideas: pet.repurposeIdeas)
                    .padding(.horizontal, EKKOSpacing.horizontalPadding)
                    .transition(.opacity.combined(with: .move(edge: .top)))
            }

            SectionHeader(title: L("material_data"))
            HStack(spacing: EKKOSpacing.sm) {
                InfoStatCard(value: "100%", label: L("recyclable_label"))
                InfoStatCard(value: "450 años", label: L("degradation"))
                InfoStatCard(value: "70°C", label: L("critical_temp"))
            }
            .padding(.horizontal, EKKOSpacing.horizontalPadding)
        }
    }
}

struct PETTypeRow: View {
    let pet: PlasticType
    let isSelected: Bool
    let isCollapsed: Bool
    let onTap: () -> Void

    var body: some View {
        if isCollapsed { EmptyView() } else {
            Button(action: onTap) {
                HStack(spacing: EKKOSpacing.md) {
                    Image("pet\(pet.id)")
                        .resizable().scaledToFit().frame(width: 36, height: 36)
                    VStack(alignment: .leading, spacing: 3) {
                        Text(pet.label)
                            .font(EKKOFonts.headline)
                            .foregroundColor(isSelected ? .white : EKKOColors.textPrimary)
                        Text(pet.examples.joined(separator: " · "))
                            .font(EKKOFonts.caption)
                            .foregroundColor(isSelected ? .white.opacity(0.8) : EKKOColors.textSecondary)
                            .lineLimit(1)
                    }
                    Spacer()
                    Image(systemName: isSelected ? "chevron.up" : "chevron.down")
                        .font(.system(size: 13, weight: .semibold))
                        .foregroundColor(isSelected ? .white.opacity(0.7) : EKKOColors.textSecondary)
                }
                .padding(EKKOSpacing.md)
                .background(isSelected ? EKKOColors.primary : EKKOColors.cardBg)
                .clipShape(RoundedRectangle(cornerRadius: EKKORadius.card))
                .shadow(color: .black.opacity(isSelected ? 0 : 0.05), radius: 4, x: 0, y: 2)
            }
            .buttonStyle(.plain)
        }
    }
}

struct LatasSection: View {
    @Binding var selectedCan: CanType?
    var body: some View {
        VStack(spacing: EKKOSpacing.md) {
            SectionHeader(title: L("can_types"))
            VStack(spacing: EKKOSpacing.sm) {
                ForEach(EKKOData.canTypes) { can in
                    CanTypeRow(can: can, isSelected: selectedCan?.id == can.id,
                        isCollapsed: selectedCan != nil && selectedCan?.id != can.id) {
                        withAnimation(.spring(response: 0.35, dampingFraction: 0.75)) {
                            selectedCan = (selectedCan?.id == can.id) ? nil : can
                        }
                    }
                }
            }
            .padding(.horizontal, EKKOSpacing.horizontalPadding)

            if let can = selectedCan {
                SectionHeader(title: L("health_risks"))
                DeepHealthCard(risks: can.healthRisks)
                    .padding(.horizontal, EKKOSpacing.horizontalPadding)
                    .transition(.opacity.combined(with: .move(edge: .top)))
                SectionHeader(title: L("repurpose"))
                DynamicRepurposeCard(ideas: can.repurposeIdeas)
                    .padding(.horizontal, EKKOSpacing.horizontalPadding)
                    .transition(.opacity.combined(with: .move(edge: .top)))
            }

            SectionHeader(title: L("material_data"))
            HStack(spacing: EKKOSpacing.sm) {
                InfoStatCard(value: "100%", label: L("recyclable_label"))
                InfoStatCard(value: "200 años", label: L("degradation"))
                InfoStatCard(value: "660°C", label: L("melting"))
            }
            .padding(.horizontal, EKKOSpacing.horizontalPadding)
        }
    }
}

struct CanTypeRow: View {
    let can: CanType; let isSelected: Bool; let isCollapsed: Bool; let onTap: () -> Void
    var body: some View {
        if isCollapsed { EmptyView() } else {
            Button(action: onTap) {
                HStack(spacing: EKKOSpacing.md) {
                    ZStack {
                        Circle()
                            .fill(isSelected ? Color.white.opacity(0.25) : EKKOColors.background)
                            .frame(width: 36, height: 36)
                        Image(systemName: can.id == 1 ? "cylinder" : "cylinder.fill")
                            .font(.system(size: 15, weight: .bold))
                            .foregroundColor(isSelected ? .white : EKKOColors.primary)
                    }
                    VStack(alignment: .leading, spacing: 3) {
                        Text(can.label).font(EKKOFonts.headline)
                            .foregroundColor(isSelected ? .white : EKKOColors.textPrimary)
                        Text(can.examples.joined(separator: " · ")).font(EKKOFonts.caption)
                            .foregroundColor(isSelected ? .white.opacity(0.8) : EKKOColors.textSecondary).lineLimit(1)
                    }
                    Spacer()
                    Image(systemName: isSelected ? "chevron.up" : "chevron.down")
                        .font(.system(size: 13, weight: .semibold))
                        .foregroundColor(isSelected ? .white.opacity(0.7) : EKKOColors.textSecondary)
                }
                .padding(EKKOSpacing.md)
                .background(isSelected ? EKKOColors.primary : EKKOColors.cardBg)
                .clipShape(RoundedRectangle(cornerRadius: EKKORadius.card))
                .shadow(color: .black.opacity(isSelected ? 0 : 0.05), radius: 4, x: 0, y: 2)
            }
            .buttonStyle(.plain)
        }
    }
}

struct DeepHealthCard: View {
    let risks: [HealthRisk]
    var sortedRisks: [HealthRisk] { risks.sorted { $0.level.sortOrder < $1.level.sortOrder } }

    var body: some View {
        VStack(alignment: .leading, spacing: EKKOSpacing.md) {
            HStack(spacing: EKKOSpacing.sm) {
                Image(systemName: "cross.case.fill")
                    .foregroundColor(EKKOColors.danger)
                    .font(.system(size: 16, weight: .semibold))
                Text(L("health_risks_title"))
                    .font(EKKOFonts.headline)
                    .foregroundColor(EKKOColors.textPrimary)
                Spacer()
                let highCount = risks.filter { $0.level == .critico || $0.level == .alto }.count
                if highCount > 0 {
                    Text("\(highCount) \(L("serious"))")
                        .font(.system(size: 11, weight: .bold))
                        .foregroundColor(EKKOColors.danger)
                        .padding(.horizontal, 8).padding(.vertical, 3)
                        .background(EKKOColors.danger.opacity(0.1))
                        .clipShape(Capsule())
                }
            }
            VStack(spacing: EKKOSpacing.sm) {
                ForEach(sortedRisks) { risk in DeepRiskRow(risk: risk) }
            }
        }
        .padding(EKKOSpacing.md)
        .ekkoCard()
    }
}

struct DeepRiskRow: View {
    let risk: HealthRisk
    @State private var expanded = false

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            Button {
                withAnimation(.spring(response: 0.3, dampingFraction: 0.8)) { expanded.toggle() }
            } label: {
                HStack(alignment: .top, spacing: EKKOSpacing.sm) {
                    HStack(spacing: 4) {
                        Image(systemName: risk.level.icon).font(.system(size: 10, weight: .bold))
                        Text(risk.level.displayName).font(.system(size: 11, weight: .bold))
                    }
                    .foregroundColor(risk.level.color)
                    .padding(.horizontal, 8).padding(.vertical, 4)
                    .background(risk.level.bgColor).clipShape(Capsule())
                    .frame(minWidth: 90, alignment: .leading)

                    VStack(alignment: .leading, spacing: 2) {
                        Text(risk.title)
                            .font(.system(size: 14, weight: .semibold))
                            .foregroundColor(EKKOColors.textPrimary)
                            .multilineTextAlignment(.leading)
                        Text(risk.description)
                            .font(.system(size: 12))
                            .foregroundColor(EKKOColors.textSecondary)
                            .multilineTextAlignment(.leading)
                    }
                    Spacer()
                    Image(systemName: expanded ? "chevron.up" : "chevron.down")
                        .font(.system(size: 11, weight: .medium))
                        .foregroundColor(EKKOColors.textSecondary)
                }
                .padding(.vertical, EKKOSpacing.sm)
            }
            .buttonStyle(.plain)

            if expanded {
                VStack(alignment: .leading, spacing: EKKOSpacing.sm) {
                    Divider()
                    HStack(alignment: .top, spacing: EKKOSpacing.sm) {
                        Image(systemName: risk.level == .recomendacion ? "lightbulb" : "stethoscope")
                            .font(.system(size: 13))
                            .foregroundColor(risk.level == .recomendacion ? Color(hex: "#1565C0") : EKKOColors.primary)
                            .frame(width: 20)
                        Text(risk.consequence)
                            .font(.system(size: 13))
                            .foregroundColor(EKKOColors.textPrimary)
                            .fixedSize(horizontal: false, vertical: true)
                    }
                    if !risk.affectedSystems.isEmpty && risk.level != .recomendacion {
                        HStack(alignment: .top, spacing: EKKOSpacing.sm) {
                            Image(systemName: "figure.arms.open")
                                .font(.system(size: 13))
                                .foregroundColor(EKKOColors.textSecondary)
                                .frame(width: 20)
                            Text(L("affects") + ": \(risk.affectedSystems)")
                                .font(.system(size: 12))
                                .foregroundColor(EKKOColors.textSecondary)
                                .fixedSize(horizontal: false, vertical: true)
                        }
                    }
                }
                .padding(.leading, 98)
                .padding(.bottom, EKKOSpacing.sm)
                .transition(.opacity.combined(with: .move(edge: .top)))
            }
            Divider()
        }
    }
}

struct DynamicRepurposeCard: View {
    let ideas: [RepurposeIdea]
    var body: some View {
        VStack(alignment: .leading, spacing: EKKOSpacing.md) {
            HStack(spacing: EKKOSpacing.sm) {
                ZStack {
                    RoundedRectangle(cornerRadius: 8).fill(Color(hex: "#FFF3E0")).frame(width: 32, height: 32)
                    Image(systemName: "lightbulb.fill").font(.system(size: 15, weight: .medium)).foregroundColor(Color(hex: "#E65100"))
                }
                Text(L("repurpose_title")).font(EKKOFonts.headline).foregroundColor(EKKOColors.textPrimary)
            }
            VStack(spacing: 0) {
                ForEach(ideas.indices, id: \.self) { i in
                    let idea = ideas[i]
                    HStack(alignment: .top, spacing: EKKOSpacing.md) {
                        ZStack {
                            Circle().fill(EKKOColors.accentSoft).frame(width: 36, height: 36)
                            Image(systemName: idea.icon).font(.system(size: 15, weight: .medium)).foregroundColor(EKKOColors.primary)
                        }
                        VStack(alignment: .leading, spacing: 2) {
                            Text(idea.title).font(EKKOFonts.subheadline).fontWeight(.semibold).foregroundColor(EKKOColors.textPrimary)
                            Text(idea.description).font(EKKOFonts.caption).foregroundColor(EKKOColors.textSecondary).fixedSize(horizontal: false, vertical: true)
                        }
                        Spacer()
                    }
                    .padding(.vertical, EKKOSpacing.sm)
                    if i < ideas.count - 1 { Divider().padding(.leading, 52) }
                }
            }
        }
        .padding(EKKOSpacing.md).ekkoCard()
    }
}

struct SectionHeader: View {
    let title: String
    var body: some View {
        HStack {
            Text(title).font(EKKOFonts.caption).fontWeight(.semibold)
                .foregroundColor(EKKOColors.textSecondary).tracking(1.2)
            Spacer()
        }.padding(.horizontal, EKKOSpacing.horizontalPadding)
    }
}

struct FilterChip: View {
    let label: String; let isSelected: Bool; let action: () -> Void
    var body: some View {
        Button(action: action) {
            Text(label).font(EKKOFonts.subheadline).fontWeight(.semibold)
                .foregroundColor(isSelected ? .white : EKKOColors.textPrimary)
                .padding(.horizontal, EKKOSpacing.md).padding(.vertical, 8)
                .background(isSelected ? EKKOColors.primary : EKKOColors.cardBg)
                .clipShape(Capsule())
                .shadow(color: .black.opacity(isSelected ? 0 : 0.06), radius: 4, x: 0, y: 1)
        }.buttonStyle(.plain)
    }
}

struct InfoStatCard: View {
    let value: String; let label: String
    var body: some View {
        VStack(spacing: 4) {
            Text(value).font(.system(size: 16, weight: .bold, design: .rounded)).foregroundColor(EKKOColors.textPrimary)
            Text(label).font(EKKOFonts.caption).foregroundColor(EKKOColors.textSecondary).multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity).padding(.vertical, EKKOSpacing.md).padding(.horizontal, EKKOSpacing.sm).ekkoCard()
    }
}

struct ComingSoonPlaceholder: View {
    let material: String
    var body: some View {
        VStack(spacing: EKKOSpacing.sm) {
            Image(systemName: "clock").font(.system(size: 40)).foregroundColor(EKKOColors.textSecondary.opacity(0.4))
            Text(L("coming_soon_msg") + " \(material)")
                .font(EKKOFonts.body).foregroundColor(EKKOColors.textSecondary).multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity).padding(.top, EKKOSpacing.xl * 2)
    }
}

#Preview { InfoView().environmentObject(AppState()).environmentObject(LanguageManager.shared) }
