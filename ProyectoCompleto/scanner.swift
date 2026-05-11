import SwiftUI
import AVFoundation
import CoreML
import Vision
import Combine

struct ScanResult: Equatable {
    let name: String
    let petType: String
    let recyclable: Bool
    let confidence: Float
    let tipoResiduo: String

    static func == (lhs: ScanResult, rhs: ScanResult) -> Bool {
        lhs.name == rhs.name && lhs.confidence == rhs.confidence
    }

    static func from(label: String, confidence: Float) -> ScanResult {
        switch label.lowercased() {
        case "aluminio":
            return ScanResult(name: "Lata de Aluminio", petType: "Aluminio",
                              recyclable: true, confidence: confidence, tipoResiduo: "Inorgánico")
        case "plastico":
            return ScanResult(name: "Botella PET", petType: "PET #1 (PETE)",
                              recyclable: true, confidence: confidence, tipoResiduo: "Inorgánico")
        default:
            return ScanResult(name: label.capitalized, petType: "Desconocido",
                              recyclable: false, confidence: confidence, tipoResiduo: "Inorgánico")
        }
    }
}

class CameraManager: NSObject, ObservableObject, AVCaptureVideoDataOutputSampleBufferDelegate {
    @Published var previewLayer: AVCaptureVideoPreviewLayer?
    @Published var scanResult: ScanResult?
    @Published var isAnalyzing = false

    private let session = AVCaptureSession()
    private let videoOutput = AVCaptureVideoDataOutput()
    private var vnModel: VNCoreMLModel?

    override init() {
        super.init()
        setupCamera()
        loadModel()
    }

    private func loadModel() {
        guard let mlModel = try? residuos_modelML(configuration: MLModelConfiguration()).model,
              let model = try? VNCoreMLModel(for: mlModel) else {
            print("⚠️ No se encontró el modelo residuos_modelML.")
            return
        }
        self.vnModel = model
    }

    private func setupCamera() {
        session.sessionPreset = .photo
        guard let device = AVCaptureDevice.default(.builtInWideAngleCamera, for: .video, position: .back),
              let input = try? AVCaptureDeviceInput(device: device) else {
            print("⚠️ Sin acceso a cámara.")
            return
        }
        if session.canAddInput(input) { session.addInput(input) }
        videoOutput.setSampleBufferDelegate(self, queue: DispatchQueue(label: "cameraQueue"))
        videoOutput.alwaysDiscardsLateVideoFrames = true
        if session.canAddOutput(videoOutput) { session.addOutput(videoOutput) }
        let layer = AVCaptureVideoPreviewLayer(session: session)
        layer.videoGravity = .resizeAspectFill
        self.previewLayer = layer
        DispatchQueue.global(qos: .userInitiated).async { self.session.startRunning() }
    }

    func analyze() { isAnalyzing = true }

    func reset() {
        scanResult = nil
        isAnalyzing = false
    }

    func captureOutput(_ output: AVCaptureOutput,
                       didOutput sampleBuffer: CMSampleBuffer,
                       from connection: AVCaptureConnection) {
        guard isAnalyzing,
              let model = vnModel,
              let pixelBuffer = CMSampleBufferGetImageBuffer(sampleBuffer) else { return }
        let request = VNCoreMLRequest(model: model) { [weak self] req, _ in
            guard let results = req.results as? [VNClassificationObservation],
                  let top = results.first else { return }
            let result = ScanResult.from(label: top.identifier, confidence: top.confidence)
            DispatchQueue.main.async {
                self?.scanResult = result
                self?.isAnalyzing = false
            }
        }
        request.imageCropAndScaleOption = .centerCrop
        try? VNImageRequestHandler(cvPixelBuffer: pixelBuffer, options: [:]).perform([request])
    }
}

struct CameraPreview: UIViewRepresentable {
    let manager: CameraManager
    func makeUIView(context: Context) -> UIView {
        let view = UIView()
        view.backgroundColor = UIColor.systemBackground
        DispatchQueue.main.async {
            if let layer = manager.previewLayer {
                layer.frame = view.bounds
                view.layer.addSublayer(layer)
            }
        }
        return view
    }
    func updateUIView(_ uiView: UIView, context: Context) {
        manager.previewLayer?.frame = uiView.bounds
    }
}

struct ScanView: View {
    @EnvironmentObject var appState: AppState
    @EnvironmentObject var languageManager: LanguageManager
    @StateObject private var camera = CameraManager()
    @State private var showInfo = false
    @State private var lastResult: ScanResult? = nil

    var body: some View {
        let _ = languageManager.currentLanguage
        NavigationStack {
            ZStack {
                EKKOColors.scanResultBg.ignoresSafeArea()

                VStack(spacing: 0) {
                    VStack(alignment: .leading, spacing: 4) {
                        Text(L("scan_title"))
                            .font(.system(size: 32, weight: .bold, design: .rounded))
                            .foregroundColor(EKKOColors.primary)
                        Text(L("scan_instruction"))
                            .font(EKKOFonts.subheadline)
                            .foregroundColor(EKKOColors.primary.opacity(0.6))
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.horizontal, EKKOSpacing.horizontalPadding)
                    .padding(.top, EKKOSpacing.lg)
                    .padding(.bottom, EKKOSpacing.md)

                    ZStack {
                        RoundedRectangle(cornerRadius: 24)
                            .fill(EKKOColors.primary.opacity(0.08))
                            .overlay(
                                RoundedRectangle(cornerRadius: 24)
                                    .strokeBorder(EKKOColors.primary.opacity(0.2), lineWidth: 1.5)
                            )
                        CameraPreview(manager: camera)
                            .clipShape(RoundedRectangle(cornerRadius: 24))
                        ViewfinderCorners()
                            .frame(width: 180, height: 180)
                        if camera.isAnalyzing {
                            VStack(spacing: 10) {
                                ProgressView().tint(EKKOColors.primary).scaleEffect(1.4)
                                Text(L("scanning"))
                                    .font(EKKOFonts.subheadline)
                                    .foregroundColor(EKKOColors.primary)
                            }
                            .padding(20)
                            .background(.ultraThinMaterial)
                            .clipShape(RoundedRectangle(cornerRadius: 14))
                        }
                    }
                    .frame(height: 380)
                    .padding(.horizontal, EKKOSpacing.horizontalPadding)

                    Button {
                        if !camera.isAnalyzing && camera.scanResult == nil {
                            camera.analyze()
                        }
                    } label: {
                        Text(camera.isAnalyzing ? L("scanning") : L("scan_button"))
                            .font(EKKOFonts.headline)
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 16)
                            .background(camera.isAnalyzing
                                        ? EKKOColors.primary.opacity(0.5)
                                        : EKKOColors.primary)
                            .clipShape(RoundedRectangle(cornerRadius: 14))
                    }
                    .disabled(camera.isAnalyzing || camera.scanResult != nil)
                    .padding(.horizontal, EKKOSpacing.horizontalPadding)
                    .padding(.top, EKKOSpacing.md)

                    Spacer()
                }

                if let result = camera.scanResult {
                    ScanResultPopup(result: result) {
                        withAnimation { camera.reset() }
                    } onMoreInfo: {
                        lastResult = camera.scanResult
                        camera.reset()
                        showInfo = true
                    }
                    .transition(.move(edge: .bottom).combined(with: .opacity))
                    .animation(.spring(response: 0.4, dampingFraction: 0.75), value: camera.scanResult != nil)
                }
            }
            .navigationBarHidden(true)
            .sheet(isPresented: $showInfo) {
                if let result = lastResult {
                    EKKOInfoView(material: result.name)
                }
            }
        }
    }

    struct ViewfinderCorners: View {
        let size: CGFloat = 28
        let thickness: CGFloat = 3
        var body: some View {
            GeometryReader { geo in
                let w = geo.size.width; let h = geo.size.height
                ZStack {
                    cornerPath(w: w, h: h, corner: .topLeft).stroke(EKKOColors.primary, lineWidth: thickness)
                    cornerPath(w: w, h: h, corner: .topRight).stroke(EKKOColors.primary, lineWidth: thickness)
                    cornerPath(w: w, h: h, corner: .bottomLeft).stroke(EKKOColors.primary, lineWidth: thickness)
                    cornerPath(w: w, h: h, corner: .bottomRight).stroke(EKKOColors.primary, lineWidth: thickness)
                }
            }
        }
        enum Corner { case topLeft, topRight, bottomLeft, bottomRight }
        func cornerPath(w: CGFloat, h: CGFloat, corner: Corner) -> Path {
            var path = Path()
            switch corner {
            case .topLeft:     path.move(to: .init(x: 0, y: size)); path.addLine(to: .init(x: 0, y: 0)); path.addLine(to: .init(x: size, y: 0))
            case .topRight:    path.move(to: .init(x: w-size, y: 0)); path.addLine(to: .init(x: w, y: 0)); path.addLine(to: .init(x: w, y: size))
            case .bottomLeft:  path.move(to: .init(x: 0, y: h-size)); path.addLine(to: .init(x: 0, y: h)); path.addLine(to: .init(x: size, y: h))
            case .bottomRight: path.move(to: .init(x: w-size, y: h)); path.addLine(to: .init(x: w, y: h)); path.addLine(to: .init(x: w, y: h-size))
            }
            return path
        }
    }

    struct ScanResultPopup: View {
        let result: ScanResult
        let onDismiss: () -> Void
        let onMoreInfo: () -> Void

        var confidenceColor: Color {
            switch result.confidence {
            case 0.8...: return EKKOColors.success
            case 0.5..<0.8: return .orange
            default: return EKKOColors.danger
            }
        }

        var body: some View {
            VStack(spacing: 0) {
                Spacer()
                VStack(alignment: .leading, spacing: EKKOSpacing.md) {
                    RoundedRectangle(cornerRadius: 3)
                        .fill(Color.gray.opacity(0.3))
                        .frame(width: 40, height: 5)
                        .frame(maxWidth: .infinity)
                        .padding(.top, EKKOSpacing.sm)

                    HStack(spacing: 6) {
                        Image(systemName: result.recyclable ? "checkmark.circle.fill" : "xmark.circle.fill")
                            .foregroundColor(result.recyclable ? EKKOColors.success : EKKOColors.danger)
                        Text(result.recyclable ? L("recyclable") : L("not_recyclable"))
                            .font(.system(size: 13, weight: .semibold))
                            .foregroundColor(result.recyclable ? EKKOColors.success : EKKOColors.danger)
                    }
                    .padding(.horizontal, 12).padding(.vertical, 6)
                    .background((result.recyclable ? EKKOColors.success : EKKOColors.danger).opacity(0.1))
                    .clipShape(Capsule())

                    Text(result.name)
                        .font(.system(size: 22, weight: .bold, design: .rounded))
                        .foregroundColor(EKKOColors.textPrimary)

                    HStack(spacing: EKKOSpacing.sm) {
                        ScanDetailCard(icon: "tag",  label: L("type"),  value: result.petType)
                        ScanDetailCard(icon: "leaf", label: L("waste"), value: result.tipoResiduo)
                    }

                    VStack(alignment: .leading, spacing: 6) {
                        HStack {
                            Text(L("confidence"))
                                .font(EKKOFonts.caption).foregroundColor(EKKOColors.textSecondary)
                            Spacer()
                            Text("\(Int(result.confidence * 100))%")
                                .font(.system(size: 15, weight: .bold, design: .rounded))
                                .foregroundColor(confidenceColor)
                        }
                        GeometryReader { geo in
                            ZStack(alignment: .leading) {
                                RoundedRectangle(cornerRadius: 6).fill(Color.gray.opacity(0.15)).frame(height: 10)
                                RoundedRectangle(cornerRadius: 6).fill(confidenceColor)
                                    .frame(width: geo.size.width * CGFloat(result.confidence), height: 10)
                            }
                        }
                        .frame(height: 10)
                    }
                    .padding(EKKOSpacing.md)
                    .background(EKKOColors.background)
                    .clipShape(RoundedRectangle(cornerRadius: 14))

                    HStack(spacing: EKKOSpacing.sm) {
                        Button(action: onDismiss) {
                            Text(L("close"))
                                .font(EKKOFonts.headline).foregroundColor(EKKOColors.primary)
                                .frame(maxWidth: .infinity).padding(.vertical, 14)
                                .background(EKKOColors.accentSoft).clipShape(RoundedRectangle(cornerRadius: 14))
                        }.buttonStyle(.plain)

                        Button(action: onMoreInfo) {
                            Text(L("more_info"))
                                .font(EKKOFonts.headline).foregroundColor(.white)
                                .frame(maxWidth: .infinity).padding(.vertical, 14)
                                .background(EKKOColors.primary).clipShape(RoundedRectangle(cornerRadius: 14))
                        }.buttonStyle(.plain)
                    }
                    .padding(.bottom, EKKOSpacing.sm)
                }
                .padding(.horizontal, EKKOSpacing.horizontalPadding)
                .padding(.bottom, EKKOSpacing.lg + 60)
                .background(Color("ekko-popupBg"))
                .clipShape(RoundedRectangle(cornerRadius: 28))
                .shadow(color: Color.primary.opacity(0.12), radius: 20, x: 0, y: -4)
            }
            .ignoresSafeArea(edges: .bottom)
        }
    }

    struct ScanDetailCard: View {
        let icon: String; let label: String; let value: String
        var body: some View {
            HStack(spacing: EKKOSpacing.sm) {
                ZStack {
                    RoundedRectangle(cornerRadius: 8).fill(EKKOColors.accentSoft).frame(width: 36, height: 36)
                    Image(systemName: icon).font(.system(size: 15)).foregroundColor(EKKOColors.primary)
                }
                VStack(alignment: .leading, spacing: 1) {
                    Text(label).font(EKKOFonts.caption).foregroundColor(EKKOColors.textSecondary)
                    Text(value).font(.system(size: 14, weight: .semibold)).foregroundColor(EKKOColors.textPrimary)
                }
            }
            .padding(EKKOSpacing.md).frame(maxWidth: .infinity, alignment: .leading)
            .background(EKKOColors.background).clipShape(RoundedRectangle(cornerRadius: 12))
        }
    }
}
