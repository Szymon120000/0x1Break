import SwiftUI
import UIKit

/// Full-screen bouncing 0x1Break logo (1.1.0 home screen).  The logo
/// drifts edge-to-edge on independent linear autoreversing axes, scaled
/// to the actual view size so it behaves the same on iPhone and iPad.
private struct DvdLogoView: View {
    @State private var origin = CGPoint(x: 50, y: 50)

    var body: some View {
        GeometryReader { geo in
            Image("dvd_logo")
                .resizable()
                .scaledToFit()
                .frame(width: 100, height: 100)
                .position(origin)
                .onAppear {
                    let maxX = max(geo.size.width - 50, 50)
                    let maxY = max(geo.size.height - 50, 50)
                    let spanX = max(maxX - 50, 1)
                    let spanY = max(maxY - 50, 1)
                    withAnimation(
                        .linear(duration: spanX / 82.5)
                            .repeatForever(autoreverses: true)) {
                        origin.x = maxX
                    }
                    withAnimation(
                        .linear(duration: spanY / 82.5)
                            .repeatForever(autoreverses: true)) {
                        origin.y = maxY
                    }
                }
        }
    }
}

struct ContentView: View {
    @Environment(\.scenePhase) private var scenePhase

    private enum Phase: Int {
        case idle = 0
        case kaslr = 1
        case exploit = 2
        case done = 3
        case failed = 4
    }

    @State private var phase: Phase = .idle
    @StateObject private var logPullServer = LogPullServer()

    private var title: String {
        switch phase {
        case .idle: return "tap logo to run 0x1Break"
        case .failed: return "failed — reboot and try again"
        case .kaslr: return "defeating kASLR..."
        case .exploit: return "initializing kernel R/W..."
        case .done: return "kernel R/W ready"
        }
    }

    private var isEnabled: Bool {
        phase == .idle || phase == .failed
    }

    var body: some View {
        ZStack(alignment: .bottom) {
            DvdLogoView()
                .contentShape(Rectangle())
                .onTapGesture {
                    if isEnabled { run() }
                }

            VStack(spacing: 4) {
                Text(title)
                    .font(.footnote)
                    .foregroundColor(phase == .failed ? .red : .secondary)
                if phase == .failed {
                    Text(String(cString: DemoLastFailureText()))
                        .font(.caption2)
                        .foregroundColor(.red)
                        .multilineTextAlignment(.center)
                        .textSelection(.enabled)
                        .padding(.horizontal, 16)
                }
                Text(logPullServer.status)
                    .font(.caption2)
                    .foregroundColor(.secondary)
                Text("PULL \(logPullServer.token)")
                    .font(.system(.caption, design: .monospaced))
                    .foregroundColor(.secondary)
                    .textSelection(.enabled)
                Text("TCP port 8765; trusted local network only")
                    .font(.caption2)
                    .foregroundColor(.secondary)
                Text("Commands: STATUS / KRW_INIT / SPTM_OBSERVE / SPTM_WRITE_TEST")
                    .font(.caption2)
                    .foregroundColor(.secondary)
            }
            .padding(.horizontal, 16)
            .padding(.bottom, 12)
        }
        .navigationTitle("0x1Break")
        .navigationBarTitleDisplayMode(.inline)
        .onAppear {
            if scenePhase == .active {
                logPullServer.start()
            }
            if CommandLine.arguments.contains("--auto-run") {
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                    run()
                }
            }
        }
        .onChange(of: scenePhase) { newPhase in
            if newPhase == .active {
                logPullServer.start()
            } else {
                logPullServer.stop()
            }
        }
        .onDisappear {
            logPullServer.stop()
        }
    }

    private func run() {
        guard isEnabled else { return }
        phase = .kaslr
        UIApplication.shared.isIdleTimerDisabled = true
        DemoRun { newPhase in
            DispatchQueue.main.async {
                guard let mapped = Phase(rawValue: Int(newPhase.rawValue)) else {
                    return
                }
                phase = mapped
                if mapped == .failed {
                    UIApplication.shared.isIdleTimerDisabled = false
                } else if mapped == .done {
                    UIApplication.shared.isIdleTimerDisabled = false
                }
            }
        }
    }
}
