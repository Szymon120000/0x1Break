import SwiftUI
import UIKit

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
        case .idle: return "run 0x1Break"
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
        VStack {
            Spacer()
            Button(action: run) {
                Text(title)
                    .foregroundColor(phase == .idle ? .blue : .primary)
                    .multilineTextAlignment(.center)
            }
            .buttonStyle(.plain)
            .disabled(!isEnabled)
            if phase == .done {
                Text("This build does not modify SpringBoard. SPTM test commands run over the token command channel.")
                    .font(.footnote)
                    .foregroundColor(.secondary)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 24)
                    .padding(.top, 12)
            }
            if phase == .failed {
                Text(String(cString: DemoLastFailureText()))
                    .font(.footnote)
                    .foregroundColor(.red)
                    .multilineTextAlignment(.leading)
                    .textSelection(.enabled)
                    .padding(.horizontal, 16)
                    .padding(.top, 12)
            }
            VStack(spacing: 6) {
                Text(logPullServer.status)
                    .font(.footnote)
                    .foregroundColor(.secondary)
                Text("PULL \(logPullServer.token)")
                    .font(.system(.footnote, design: .monospaced))
                    .textSelection(.enabled)
                Text("TCP port 8765; trusted local network only")
                    .font(.caption2)
                    .foregroundColor(.secondary)
                Text("Token commands: STATUS / KRW_INIT / SPTM_OBSERVE / SPTM_WRITE_TEST")
                    .font(.caption2)
                    .foregroundColor(.secondary)
                Text("SPTM_WRITE_TEST writes one counter and restores it; trusted LAN only")
                    .font(.caption2)
                    .foregroundColor(.secondary)
            }
            .padding(.horizontal, 16)
            .padding(.top, 12)
            Spacer()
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
