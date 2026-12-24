import Foundation

let allDistros: [Distro] = [
    Distro(name: "Alpine Linux", icon: "mountain.2.fill", desc: "Distro paling ringan, basis musl & BusyBox. Cocok buat Docker & UTM di iPhone.", packageManager: "apk", commands: [
        LinuxCommand(command: "apk update", function: "Update daftar paket", example: "apk update", distroName: "Alpine"),
        LinuxCommand(command: "apk add git", function: "Install paket git", example: "apk add git zsh nano", distroName: "Alpine"),
        LinuxCommand(command: "apk cache clean", function: "Bersihkan cache apk biar lega", example: "apk cache clean", distroName: "Alpine"),
    ]),
    Distro(name: "Debian", icon: "circle.fill", desc: "Distro paling stabil, basisnya Ubuntu & banyak server.", packageManager: "apt", commands: [
        LinuxCommand(command: "apt update && apt upgrade", function: "Update semua paket", example: "apt update && apt upgrade -y", distroName: "Debian"),
        LinuxCommand(command: "apt install git", function: "Install paket", example: "apt install -y git curl", distroName: "Debian"),
        LinuxCommand(command: "apt autoremove", function: "Hapus paket sampah", example: "apt autoremove -y", distroName: "Debian"),
    ]),
    Distro(name: "Ubuntu", icon: "bolt.circle.fill", desc: "Turunan Debian, paling populer buat pemula.", packageManager: "apt", commands: [
        LinuxCommand(command: "sudo apt update", function: "Update repo", example: "sudo apt update", distroName: "Ubuntu"),
        LinuxCommand(command: "sudo apt install docker.io", function: "Install Docker", example: "sudo apt install -y docker.io", distroName: "Ubuntu"),
        LinuxCommand(command: "chmod +x file.sh", function: "Bikin file bisa dieksekusi", example: "chmod +x install.sh", distroName: "Ubuntu"),
    ]),
    Distro(name: "Arch Linux", icon: "triangle.fill", desc: "Rolling release, selalu update terbaru.", packageManager: "pacman", commands: [
        LinuxCommand(command: "pacman -Syu", function: "Update sistem total", example: "sudo pacman -Syu", distroName: "Arch"),
        LinuxCommand(command: "pacman -S git", function: "Install paket", example: "sudo pacman -S git vim", distroName: "Arch"),
        LinuxCommand(command: "neofetch", function: "Lihat info sistem keren", example: "neofetch", distroName: "Arch"),
    ]),
    Distro(name: "Fedora", icon: "f.circle.fill", desc: "Distro dari RedHat, teknologi terbaru.", packageManager: "dnf", commands: [
        LinuxCommand(command: "dnf update", function: "Update sistem", example: "sudo dnf update -y", distroName: "Fedora"),
        LinuxCommand(command: "dnf install git", function: "Install paket", example: "sudo dnf install git", distroName: "Fedora"),
    ]),
    Distro(name: "Kali Linux", icon: "shield.fill", desc: "Distro buat hacking / OSINT / pentest.", packageManager: "apt", commands: [
        LinuxCommand(command: "nmap -sV 192.168.1.1", function: "Scan port & service target", example: "nmap -sV 192.168.1.1", distroName: "Kali"),
        LinuxCommand(command: "sherlock username", function: "Cari username di sosmed", example: "sherlock edhotensei", distroName: "Kali"),
        LinuxCommand(command: "msfconsole", function: "Buka Metasploit Framework", example: "msfconsole", distroName: "Kali"),
    ]),
]

let extraDistros: [Distro] = [
    Distro(name: "Gentoo", icon: "g.circle.fill", desc: "Compile semua dari source, paling custom.", packageManager: "emerge", commands: [
        LinuxCommand(command: "emerge --sync", function: "Sync repo Gentoo", example: "emerge --sync", distroName: "Gentoo"),
        LinuxCommand(command: "emerge -av git", function: "Install paket", example: "emerge -av git", distroName: "Gentoo"),
    ]),
    Distro(name: "NixOS", icon: "n.circle.fill", desc: "Sistem declaratif, bisa rollback kapan aja.", packageManager: "nix", commands: [
        LinuxCommand(command: "nix-env -iA nixpkgs.git", function: "Install paket", example: "nix-env -iA nixpkgs.git", distroName: "NixOS"),
        LinuxCommand(command: "nixos-rebuild switch", function: "Apply config baru", example: "sudo nixos-rebuild switch", distroName: "NixOS"),
    ]),
    Distro(name: "Void Linux", icon: "v.circle.fill", desc: "Ringan, pake runit bukan systemd.", packageManager: "xbps", commands: [
        LinuxCommand(command: "xbps-install -Su", function: "Update sistem", example: "sudo xbps-install -Su", distroName: "Void Linux"),
    ]),
    Distro(name: "openSUSE", icon: "o.circle.fill", desc: "Distro Jerman, stabil, ada YaST.", packageManager: "zypper", commands: [
        LinuxCommand(command: "zypper install git", function: "Install paket", example: "sudo zypper install git", distroName: "openSUSE"),
    ]),
]

let cheatSheet: [LinuxCommand] = [
    LinuxCommand(command: "pwd", function: "Lihat posisi folder sekarang", example: "pwd", distroName: "Umum"),
    LinuxCommand(command: "ls -la", function: "Lihat isi folder + hidden", example: "ls -la", distroName: "Umum"),
    LinuxCommand(command: "mkdir baru", function: "Buat folder baru", example: "mkdir myapp", distroName: "Umum"),
    LinuxCommand(command: "rm -rf folder", function: "Hapus folder paksa (HATI-HATI!)", example: "rm -rf node_modules", distroName: "Umum"),
    LinuxCommand(command: "df -h", function: "Cek sisa penyimpanan", example: "df -h", distroName: "Umum"),
    LinuxCommand(command: "free -h", function: "Cek sisa RAM", example: "free -h", distroName: "Umum"),
    LinuxCommand(command: "ip addr", function: "Cek IP address", example: "ip addr", distroName: "Umum"),
    LinuxCommand(command: "clear", function: "Bersihkan layar terminal", example: "clear", distroName: "Umum"),
]
