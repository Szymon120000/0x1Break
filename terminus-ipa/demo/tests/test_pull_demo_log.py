import socketserver
import sys
import tempfile
import threading
import unittest
from contextlib import contextmanager
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "tools"))
import pull_demo_log


@contextmanager
def response_server(response):
    class Handler(socketserver.BaseRequestHandler):
        def handle(self):
            request_line = bytearray()
            while b"\n" not in request_line and len(request_line) < 256:
                chunk = self.request.recv(256 - len(request_line))
                if not chunk:
                    break
                request_line.extend(chunk)
            self.server.request_line = bytes(request_line)
            self.request.sendall(response)

    class Server(socketserver.ThreadingTCPServer):
        allow_reuse_address = True
        daemon_threads = True

    server = Server(("127.0.0.1", 0), Handler)
    thread = threading.Thread(target=server.serve_forever, daemon=True)
    thread.start()
    try:
        yield server
    finally:
        server.shutdown()
        server.server_close()
        thread.join(timeout=2)


class PullDemoLogTests(unittest.TestCase):
    TOKEN = "0123456789abcdef0123456789ABCDEF"

    def test_pulls_exact_log_and_sends_read_only_request(self):
        payload = b"demo diagnostic log\n"
        with tempfile.TemporaryDirectory() as directory:
            output = Path(directory) / "Demo.log"
            with response_server(f"OK {len(payload)}\n".encode() + payload) as server:
                byte_count = pull_demo_log.pull_log(
                    "127.0.0.1",
                    f"PULL {self.TOKEN}",
                    output,
                    port=server.server_address[1],
                )

            self.assertEqual(byte_count, len(payload))
            self.assertEqual(output.read_bytes(), payload)
            self.assertEqual(server.request_line, f"PULL {self.TOKEN}\n".encode())

    def test_rejects_bad_token_before_connecting(self):
        with tempfile.TemporaryDirectory() as directory:
            with self.assertRaisesRegex(pull_demo_log.PullError, "token"):
                pull_demo_log.pull_log(
                    "127.0.0.1", "bad-token", Path(directory) / "Demo.log", port=1
                )

    def test_reports_device_error_without_creating_output(self):
        with tempfile.TemporaryDirectory() as directory:
            output = Path(directory) / "Demo.log"
            with response_server(b"ERR unauthorized\n") as server:
                with self.assertRaisesRegex(pull_demo_log.PullError, "unauthorized"):
                    pull_demo_log.pull_log(
                        "127.0.0.1",
                        self.TOKEN,
                        output,
                        port=server.server_address[1],
                    )
            self.assertFalse(output.exists())

    def test_rejects_oversized_log_before_receiving_payload(self):
        with tempfile.TemporaryDirectory() as directory:
            output = Path(directory) / "Demo.log"
            with response_server(b"OK 100\n") as server:
                with self.assertRaisesRegex(pull_demo_log.PullError, "above"):
                    pull_demo_log.pull_log(
                        "127.0.0.1",
                        self.TOKEN,
                        output,
                        port=server.server_address[1],
                        max_bytes=10,
                    )
            self.assertFalse(output.exists())

    def test_rejects_truncated_log_without_creating_output(self):
        with tempfile.TemporaryDirectory() as directory:
            output = Path(directory) / "Demo.log"
            with response_server(b"OK 4\nab") as server:
                with self.assertRaisesRegex(pull_demo_log.PullError, "incomplete"):
                    pull_demo_log.pull_log(
                        "127.0.0.1",
                        self.TOKEN,
                        output,
                        port=server.server_address[1],
                    )
            self.assertFalse(output.exists())


if __name__ == "__main__":
    unittest.main()
