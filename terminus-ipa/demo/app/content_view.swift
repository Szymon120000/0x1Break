import SwiftUI
import UIKit
import CoreMotion

struct ContentView: View {
    private enum Phase: Int {
        case idle = 0
        case kaslr = 1
        case exploit = 2
        case find = 3
        case remote = 4        // remotecall'ing... (1/3)
        case done = 5
        case failed = 6
        case remote2 = 7       // remotecall'ing... (2/3)
        case remote3 = 8       // remotecall'ing... (3/3)
    }

    @State private var phase: Phase = .idle
    @AppStorage("dvdLogoOverlayEnabled") private var dvdLogoOverlayEnabled = true
    @AppStorage("homeScreenGravityEnabled") private var gravityEnabled = false
    @AppStorage("homeScreenGravityApplied") private var gravityApplied = false
    @State private var motionManager = CMMotionManager()
    @State private var motionError: String?

    private var title: String {
        switch phase {
        case .idle:
            if gravityEnabled { return "run 0x1Break + gravity" }
            if gravityApplied { return "remove Home Screen gravity" }
            return "run 0x1Break"
        case .failed: return "failed — reboot and try again"
        case .kaslr: return "defeating kASLR..."
        case .exploit: return "running exploit..."
        case .find: return "finding SpringBoard..."
        case .remote: return "remotecalling... (1/3)"
        case .remote2: return "remotecalling... (2/3)"
        case .remote3: return "remotecalling... (3/3)"
        case .done: return "done!"
        }
    }

    private var isEnabled: Bool {
        phase == .idle || phase == .done || phase == .failed
    }

    private var isBlue: Bool {
        phase == .idle || phase == .done
    }

    var body: some View {
        VStack {
            Spacer()
            Toggle("DVD logo overlay", isOn: $dvdLogoOverlayEnabled)
                .disabled(!isEnabled || !DemoOverlaySupported())
                .padding(.horizontal, 32)
            Text("Adds the classic bouncing 0x1Break logo to SpringBoard.")
                .font(.footnote)
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
                .padding(.horizontal, 24)
                .padding(.top, 8)
            Toggle("Home Screen gravity", isOn: $gravityEnabled)
                .disabled(!isEnabled || !DemoGravitySupported())
                .padding(.horizontal, 32)
            Text("Uses the current device tilt to animate SpringBoard icons. Turn it off and run again to remove the animation.")
                .font(.footnote)
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
                .padding(.horizontal, 24)
                .padding(.top, 8)
            if !DemoGravitySupported() {
                Text("Gravity requires an exact supported RemoteCall target.")
                    .font(.footnote)
                    .foregroundColor(.secondary)
                    .padding(.top, 8)
            }
            if let motionError {
                Text(motionError)
                    .font(.footnote)
                    .foregroundColor(.red)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 16)
                    .padding(.top, 8)
            }
            Button(action: run) {
                Text(title)
                    .foregroundColor(isBlue ? .blue : .primary)
                    .multilineTextAlignment(.center)
            }
            .buttonStyle(.plain)
            .disabled(!isEnabled)
            if phase == .failed {
                Text(String(cString: DemoLastFailureText()))
                    .font(.footnote)
                    .foregroundColor(.red)
                    .multilineTextAlignment(.leading)
                    .textSelection(.enabled)
                    .padding(.horizontal, 16)
                    .padding(.top, 12)
            }
            Spacer()
        }
        .navigationTitle("0x1Break")
        .navigationBarTitleDisplayMode(.inline)
        .onAppear {
            updateMotionTracking()
            if CommandLine.arguments.contains("--auto-run") {
                // Give the first frame a moment to render before starting.
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                    run()
                }
            }
        }
        .onChange(of: gravityEnabled) { _, _ in
            updateMotionTracking()
        }
        .onDisappear {
            motionManager.stopDeviceMotionUpdates()
        }
    }

    private func updateMotionTracking() {
        guard gravityEnabled else {
            motionManager.stopDeviceMotionUpdates()
            motionError = nil
            return
        }
        guard motionManager.isDeviceMotionAvailable else {
            motionError = "Device motion is unavailable; gravity mode was not started."
            gravityEnabled = false
            return
        }
        motionError = nil
        motionManager.deviceMotionUpdateInterval = 1.0 / 30.0
        motionManager.startDeviceMotionUpdates(to: .main) { motion, error in
            if let error {
                motionError = "Device motion failed: \(error.localizedDescription)"
                gravityEnabled = false
                return
            }
            guard let motion else {
                motionError = "Device motion returned no gravity sample."
                gravityEnabled = false
                return
            }
            let gravity = motion.gravity
            guard gravity.x.isFinite, gravity.y.isFinite else {
                motionError = "Device motion returned an invalid gravity sample."
                gravityEnabled = false
                return
            }
            krw_duo_set_gravity_vector(gravity.x, gravity.y)
        }
    }

    private func run() {
        guard isEnabled else { return }
        guard DemoGravitySupported() || (!gravityEnabled && !gravityApplied) else {
            motionError = "Gravity mode requires an exact supported RemoteCall target."
            return
        }
        let enableGravity = gravityEnabled
        let disableGravity = !gravityEnabled && gravityApplied
        if enableGravity && !motionManager.isDeviceMotionActive {
            updateMotionTracking()
            guard motionManager.isDeviceMotionActive else { return }
        }
        phase = .kaslr
        // Long exploit phases: keep the display from sleeping mid-run.
        UIApplication.shared.isIdleTimerDisabled = true
        RemoteCallRun(dvdLogoOverlayEnabled, enableGravity, disableGravity) {
            newPhase in
            DispatchQueue.main.async {
                if let mapped = Phase(rawValue: Int(newPhase.rawValue)) {
                    phase = mapped
                    if mapped == .failed {
                        UIApplication.shared.isIdleTimerDisabled = false
                        DemoUploadLogOTA()
                        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                            DemoUploadLogOTA()
                        }
                    } else if mapped == .done {
                        if enableGravity {
                            gravityApplied = true
                        } else if disableGravity {
                            gravityApplied = false
                        }
                        // Drop to the Home Screen so the selected effect
                        // remains visible, then exit the app.
                        DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
                            UIApplication.shared.perform(
                                NSSelectorFromString("suspend"))
                            DispatchQueue.main.asyncAfter(
                                deadline: .now() + 0.5) {
                                exit(0)
                            }
                        }
                    }
                }
            }
        }
    }
}
