import SwiftUI

class FavoritesManager: ObservableObject {
    @Published var favorites: Set<String> = []
    init() { favorites = Set(UserDefaults.standard.stringArray(forKey: "favs") ?? []) }
    func toggle(_ cmd: String) {
        if favorites.contains(cmd) { favorites.remove(cmd) } else { favorites.insert(cmd) }
        UserDefaults.standard.set(Array(favorites), forKey: "favs")
    }
}

struct ContentView: View {
    @StateObject private var favs = FavoritesManager()
    @AppStorage("isDark") private var isDark = true
    @State private var searchText = ""
    var allCommands: [LinuxCommand] {
        var all: [LinuxCommand] = cheatSheet
        for d in allDistros + extraDistros { all += d.commands }
        return all
    }
    var body: some View {
        TabView {
            NavigationStack {
                List(allDistros + extraDistros) { distro in
                    NavigationLink(destination: DistroDetailView(distro: distro, favs: favs)) {
                        HStack {
                            Image(systemName: distro.icon).font(.title2).frame(width: 44, height: 44).background(Color.blue.opacity(0.15)).cornerRadius(10)
                            VStack(alignment: .leading) {
                                Text(distro.name).font(.headline)
                                Text("\(distro.packageManager)  \(distro.commands.count) perintah").font(.caption).foregroundColor(.gray)
                            }
                        }
                    }
                }
                .navigationTitle("LiXC")
                .toolbar { Button(action: { isDark.toggle() }) { Image(systemName: isDark ? "sun.max.fill" : "moon.fill") } }
            }.tabItem { Label("Distro", systemImage: "list.bullet") }
            NavigationStack {
                List(cheatSheet) { cmd in CommandRow(cmd: cmd, favs: favs) }.navigationTitle("Cheat Sheet")
            }.tabItem { Label("Cheat Sheet", systemImage: "terminal.fill") }
            NavigationStack {
                if favs.favorites.isEmpty {
                    VStack { Image(systemName: "star.slash").font(.largeTitle).foregroundColor(.gray); Text("Belum ada favorit").font(.headline) }
                } else {
                    List(allCommands.filter { favs.favorites.contains($0.command) }) { cmd in CommandRow(cmd: cmd, favs: favs) }
                }
            }.navigationTitle("Favorit").tabItem { Label("Favorit", systemImage: "star.fill") }
        }
        .preferredColorScheme(isDark ? .dark : .light)
    }
}

struct CommandRow: View {
    let cmd: LinuxCommand
    @ObservedObject var favs: FavoritesManager
    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            HStack {
                Text(cmd.command).font(.system(.body, design: .monospaced)).bold()
                Spacer()
                Button(action: { favs.toggle(cmd.command) }) { Image(systemName: favs.favorites.contains(cmd.command) ? "star.fill" : "star").foregroundColor(.yellow) }
                Button(action: { UIPasteboard.general.string = cmd.command }) { Image(systemName: "doc.on.doc").foregroundColor(.blue) }
            }
            Text(cmd.function).font(.subheadline).foregroundColor(.secondary)
            Text("\(cmd.distroName)  Contoh: \(cmd.example)").font(.caption).padding(6).background(Color.gray.opacity(0.12)).cornerRadius(6)
        }.padding(.vertical, 4)
    }
}

struct DistroDetailView: View {
    let distro: Distro
    @ObservedObject var favs: FavoritesManager
    var body: some View {
        List {
            Section { Text(distro.desc).font(.subheadline) } header: { Text("Tentang") }
            Section { ForEach(distro.commands) { CommandRow(cmd: $0, favs: favs) } } header: { Text("Perintah (\(distro.commands.count))") }
        }.navigationTitle(distro.name).navigationBarTitleDisplayMode(.inline)
    }
}
