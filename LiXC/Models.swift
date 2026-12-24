import Foundation

struct LinuxCommand: Identifiable, Hashable {
    let id = UUID()
    let command: String
    let function: String
    let example: String
    let distroName: String
}

struct Distro: Identifiable {
    let id = UUID()
    let name: String
    let icon: String
    let desc: String
    let packageManager: String
    let commands: [LinuxCommand]
}
