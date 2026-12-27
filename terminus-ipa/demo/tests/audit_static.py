#!/usr/bin/env python3

from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
APP = ROOT / "app"
KRW = ROOT.parent / "sources" / "krw"


def read(path: Path) -> str:
    return path.read_text(errors="strict")


def main() -> None:
    project = read(ROOT / "Demo.xcodeproj" / "project.pbxproj")
    assert "PRODUCT_BUNDLE_IDENTIFIER = com.forcequit.demo;" in project
    assert "name = Demo;" in project
    assert "DEVELOPMENT_TEAM" not in project
    assert "/Users/" not in project
    assert "../sources/krw" in project
    assert "../sources/kaslr" in project
    assert "kaslr_slide.c in Sources" in project
    assert "grabkernel.m in Sources" in project
    assert (KRW / "krw.m").is_file()

    runner = read(APP / "demo_run.m")
    targets = read(APP / "demo_target.m")
    content = read(APP / "content_view.swift")
    pull_server = read(APP / "log_pull_server.swift")
    bridge = read(APP / "bridging_header.h")
    info = read(APP / "info.plist")
    assert (ROOT / "tools" / "pull_demo_log.py").is_file()
    for value in (
        "iPhone12,8",
        "iPhone12,1",
        "iPhone12,3",
        "iPad12,1",
        "iPad12,2",
        "iPad16,1",
        "24B156",
        "iPhone19,2",
        "24A446",
        "iPhone19,4",
        "24A94425",
    ):
        assert value in targets
    assert "RCDemoTargetUnsupported" in runner
    assert "krw_init(" in runner
    assert "DemoPhaseDone" in runner
    assert "krw_duo_remote_call" not in runner
    assert "RemoteCallRun" not in bridge
    assert "CoreMotion" not in content
    assert "gravity" not in content.lower()
    assert "DvdLogoView" in content
    assert "dvd_logo" in content
    assert "dvd_logo.png in Resources" in project
    assert "DemoUploadLogOTA" not in content + bridge + runner
    assert "ntfy.sh" not in content + bridge + runner
    assert "NWListener" in pull_server
    assert 'request == "PULL \\(token)"' in pull_server
    assert "TCP port 8765" in content
    assert "NSLocalNetworkUsageDescription" in info
    assert "log_pull_server.swift in Sources" in project
    assert "NSMotionUsageDescription" not in info
    assert "duo_milestone.m in Sources" not in project
    assert "remotecall.m in Sources" not in project
    assert "revealer_squircle.png" not in project
    assert not (APP / "remotecall").exists()
    assert not (APP / "revealer_squircle.png").exists()
    assert not (APP / "bulk_session_lease.m").exists()

    resources = ROOT.parent / "resources"
    for name in (
        "kernelcache.iphone12,1-24B156",
        "kernelcache.iphone12,3-24B156",
        "kernelcache.iphone12,8-24B156",
        "kernelcache.iphone12,8-24A446",
        "kernelcache.iphone16,2-24A446",
        "kernelcache.iphone19,2-24A446",
        "kernelcache.iphone19,4-24A94425",
        "kernelcache.ipad12,1-24A446",
        "kernelcache.ipad16,1-24B156",
    ):
        bundled = resources / name
        assert bundled.is_file() and bundled.stat().st_size > 1_000_000, name

    print("PASS")


if __name__ == "__main__":
    main()
