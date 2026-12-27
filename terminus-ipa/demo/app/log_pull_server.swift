import Foundation
import Network
import SwiftUI

final class LogPullServer: ObservableObject {
    @Published private(set) var status = "Log pull server stopped"
    let token = UUID().uuidString.replacingOccurrences(of: "-", with: "")

    private let queue = DispatchQueue(label: "com.forcequit.demo.log-pull")
    private var listener: NWListener?

    func start() {
        guard listener == nil else { return }
        guard let port = NWEndpoint.Port(rawValue: 8765) else {
            status = "Log pull server has an invalid port"
            return
        }

        do {
            let newListener = try NWListener(using: .tcp, on: port)
            newListener.stateUpdateHandler = { [weak self] state in
                DispatchQueue.main.async {
                    switch state {
                    case .ready:
                        self?.status = "Log pull server ready"
                    case .waiting(let error):
                        self?.status = "Log pull waiting: \(error.localizedDescription)"
                    case .failed(let error):
                        self?.status = "Log pull failed: \(error.localizedDescription)"
                    case .cancelled:
                        self?.status = "Log pull server stopped"
                    default:
                        break
                    }
                }
            }
            newListener.newConnectionHandler = { [weak self] connection in
                guard let self else {
                    connection.cancel()
                    return
                }
                self.handle(connection)
            }
            listener = newListener
            status = "Starting local log pull server..."
            newListener.start(queue: queue)
        } catch {
            status = "Log pull failed: \(error.localizedDescription)"
        }
    }

    func stop() {
        listener?.cancel()
        listener = nil
        status = "Log pull server stopped"
    }

    private func handle(_ connection: NWConnection) {
        connection.start(queue: queue)
        receiveRequest(on: connection, accumulated: Data())
    }

    private func receiveRequest(on connection: NWConnection, accumulated: Data) {
        connection.receive(minimumIncompleteLength: 1, maximumLength: 256) {
            [weak self] data, _, isComplete, error in
            guard let self else {
                connection.cancel()
                return
            }
            var requestData = accumulated
            if let data {
                requestData.append(data)
            }

            if let newline = requestData.firstIndex(of: 0x0A) {
                let lineData = Data(requestData[..<newline])
                let request = String(data: lineData, encoding: .utf8)?
                    .trimmingCharacters(in: .whitespacesAndNewlines)
                self.respond(to: request ?? "", on: connection)
            } else if requestData.count >= 256 || isComplete || error != nil {
                self.send(Data("ERR invalid request\n".utf8), on: connection)
            } else {
                self.receiveRequest(on: connection, accumulated: requestData)
            }
        }
    }

    private func respond(to request: String, on connection: NWConnection) {
        if request == "PULL \(token)" {
            respondPull(on: connection)
            return
        }

        let parts = request.split(separator: " ").map(String.init)
        guard parts.count >= 2, parts[1] == token else {
            send(Data("ERR unauthorized\n".utf8), on: connection)
            return
        }

        switch parts[0] {
        case "STATUS":
            var buf = [CChar](repeating: 0, count: 4096)
            let capacity = buf.count
            let rc = buf.withUnsafeMutableBufferPointer {
                DemoCmdStatus($0.baseAddress, capacity)
            }
            if rc == 0 {
                send(Data((String(cString: buf) + "\n").utf8), on: connection)
            } else {
                send(Data("ERR status failed\n".utf8), on: connection)
            }
        case "KRW_INIT":
            DispatchQueue.global(qos: .userInitiated).async { [weak self] in
                guard let self else { return }
                let sem = DispatchSemaphore(value: 0)
                var reply = "ERR krw_init timed out\n"
                DemoRun { phase in
                    switch Int(phase.rawValue) {
                    case 3:
                        reply = "OK krw_init done\n"
                        sem.signal()
                    case 4:
                        reply = "ERR krw_init failed\n"
                        sem.signal()
                    default:
                        break
                    }
                }
                _ = sem.wait(timeout: .now() + 240)
                self.send(Data(reply.utf8), on: connection)
            }
        case "SPTM_OBSERVE", "SPTM_WRITE_TEST":
            guard parts.count >= 4 else {
                let message = "ERR usage: \(parts[0]) <token> <slide_hex> "
                    + "<state_hex> [peer_hex]\n"
                send(Data(message.utf8), on: connection)
                return
            }
            let writeTest = parts[0] == "SPTM_WRITE_TEST"
            let slide = parts[2]
            let state = parts[3]
            let peer: String? = parts.count >= 5 ? parts[4] : nil
            let peerText = peer ?? ""
            DispatchQueue.global(qos: .userInitiated).async { [weak self] in
                guard let self else { return }
                var buf = [CChar](repeating: 0, count: 16384)
                let capacity = buf.count
                let rc: Int32 = buf.withUnsafeMutableBufferPointer { ptr in
                    slide.withCString { slidePtr in
                        state.withCString { statePtr in
                            peerText.withCString { peerPtr in
                                DemoCmdSPTM(slidePtr, statePtr, peerPtr,
                                             writeTest ? 1 : 0,
                                             ptr.baseAddress, capacity)
                            }
                        }
                    }
                }
                let text = String(cString: buf)
                if rc == 0 {
                    self.send(Data((text + "\n").utf8), on: connection)
                } else {
                    self.send(Data((text.isEmpty
                                     ? "ERR sptm command failed\n"
                                     : text).utf8), on: connection)
                }
            }
        default:
            send(Data("ERR unknown command\n".utf8), on: connection)
        }
    }

    private func respondPull(on connection: NWConnection) {
        let logURL = URL(fileURLWithPath: NSHomeDirectory())
            .appendingPathComponent("Documents/Demo.log")
        do {
            let log = try Data(contentsOf: logURL)
            var response = Data("OK \(log.count)\n".utf8)
            response.append(log)
            send(response, on: connection)
        } catch {
            send(Data("ERR log unavailable\n".utf8), on: connection)
        }
    }

    private func send(_ data: Data, on connection: NWConnection) {
        connection.send(
            content: data,
            contentContext: .defaultMessage,
            isComplete: true,
            completion: .contentProcessed { error in
                if let error {
                    NSLog("[Demo] log pull send failed: %@",
                          error.localizedDescription)
                }
                connection.cancel()
            })
    }
}
