#!/usr/bin/env python3
import sys, os, json, socket, time, base64

CID = 3
PORT = 1339


def request(method, path, body=b"", timeout=600):
    s = socket.socket(socket.AF_VSOCK, socket.SOCK_STREAM)
    for opt in (socket.SO_VM_SOCKETS_BUFFER_MAX_SIZE, socket.SO_VM_SOCKETS_BUFFER_SIZE):
        s.setsockopt(socket.AF_VSOCK, opt, 4 << 20)
    s.settimeout(timeout)
    s.connect((CID, PORT))
    head = (f"{method} {path} HTTP/1.1\r\nHost: localhost\r\nConnection: close\r\n")
    if body:
        head += f"Content-Type: application/json\r\nContent-Length: {len(body)}\r\n"
    s.sendall(head.encode() + b"\r\n" + body)
    reply = b""
    while b"\r\n\r\n" not in reply:
        chunk = s.recv(65536)
        if not chunk:
            break
        reply += chunk
    hdr, _, data = reply.partition(b"\r\n\r\n")
    length = None
    for line in hdr.split(b"\r\n"):
        if line.lower().startswith(b"content-length:"):
            length = int(line.split(b":", 1)[1])
    while length is not None and len(data) < length:
        chunk = s.recv(65536)
        if not chunk:
            break
        data += chunk
    s.close()
    return hdr.decode(errors="replace"), data


def rpc(method, params=None, timeout=600):
    body = json.dumps({"method": method, "params": params or {}, "id": 1}).encode()
    hdr, data = request("POST", "/v1/rpc", body, timeout=timeout)
    try:
        return json.loads(data)
    except Exception:
        sys.exit(f"bad reply {hdr!r} {data[:300]!r}")


def app_data(bundle="com.nottelling.israce"):
    r = rpc("apps.list", {"limit": 1000})
    for a in r["result"]["apps"]:
        if a.get("bundle_id") == bundle:
            return a["data_path"]
    return None


def main():
    cmd = sys.argv[1]
    if cmd == "tap":
        x, y = int(sys.argv[2]), int(sys.argv[3])
        print(json.dumps(rpc("input.tap", {"x": x, "y": y})))
    elif cmd == "read":
        path = sys.argv[2]
        r = rpc("files.read", {"path": path})
        res = r.get("result", r)
        content = res.get("content", "")
        if res.get("encoding") == "base64":
            sys.stdout.buffer.write(base64.b64decode(content))
        else:
            sys.stdout.write(str(content))
    elif cmd == "list":
        path = sys.argv[2]
        print(json.dumps(rpc("files.list", {"path": path}), indent=1))
    elif cmd == "path":
        print(app_data())
    elif cmd == "log":
        print(app_data() + "/Documents/0x1break.log")
    elif cmd == "rpc":
        print(json.dumps(rpc(sys.argv[2], json.loads(sys.argv[3]) if len(sys.argv) > 3 else {}), indent=1))
    else:
        sys.exit("unknown cmd")


if __name__ == "__main__":
    main()
