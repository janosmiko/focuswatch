import AppKit
import Foundation

let fmt = DateFormatter()
fmt.dateFormat = "HH:mm:ss.SSS"

func ppid(_ pid: pid_t) -> String {
    let p = Process()
    p.executableURL = URL(fileURLWithPath: "/bin/ps")
    p.arguments = ["-o", "ppid=,comm=", "-p", String(pid)]
    let pipe = Pipe()
    p.standardOutput = pipe
    try? p.run()
    let d = pipe.fileHandleForReading.readDataToEndOfFile()
    p.waitUntilExit()
    return String(data: d, encoding: .utf8)?
        .trimmingCharacters(in: .whitespacesAndNewlines) ?? "?"
}

func emit(_ event: String, _ n: Notification) {
    guard let app = n.userInfo?[NSWorkspace.applicationUserInfoKey]
        as? NSRunningApplication else { return }
    let name = app.localizedName ?? "?"
    let bid = app.bundleIdentifier ?? "?"
    let pid = app.processIdentifier
    print("\(fmt.string(from: Date()))  \(event)  \(name)  [\(bid)] pid=\(pid) parent=\(ppid(pid))")
    fflush(stdout)
}

let nc = NSWorkspace.shared.notificationCenter
let events: [(NSNotification.Name, String)] = [
    (NSWorkspace.didActivateApplicationNotification, "ACTIVATE  "),
    (NSWorkspace.didDeactivateApplicationNotification, "deactivate"),
    (NSWorkspace.didLaunchApplicationNotification, "launch    "),
    (NSWorkspace.didTerminateApplicationNotification, "terminate "),
]
for (name, label) in events {
    nc.addObserver(forName: name, object: nil, queue: .main) { emit(label, $0) }
}

let front = NSWorkspace.shared.frontmostApplication
print("\(fmt.string(from: Date()))  START     \(front?.localizedName ?? "?")")
fflush(stdout)
RunLoop.main.run()
