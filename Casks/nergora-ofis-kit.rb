# Nergora Ofis Kit — Homebrew Cask (macOS)
#
# ✅ macOS sürümü Apple Developer ID ile imzalı ve NOTARIZE edilmiştir
#   (Developer ID Application + Installer, Team ID 266BJF4XCP). Gatekeeper uyarısı çıkmaz.
#
#   Her yeni sürümde sürüm + sha256 yenilenir:
#     scripts/build-release.sh --rids osx-arm64   # imzalı + notarize derleme
#     packaging/brew/update-cask.sh <sürüm>       # sürüm + sha256'yı manifestten yeniler
#
#   Yayınlama yolları:
#     · Kendi tap'imiz:  Nergora/homebrew-tap → Casks/nergora-ofis-kit.rb
#       (kullanıcı: brew install --cask nergora/tap/nergora-ofis-kit)
#     · Resmî havuz   :  homebrew/homebrew-cask → Casks/n/nergora-ofis-kit.rb (PR + audit)
cask "nergora-ofis-kit" do
  version "2026.12.25"
  sha256 "1a3cce611035bac11b0825cb1964404a337dc854ed46f8176ca5c06c6fe00052"

  url "https://github.com/Nergora/nergora-office-public/releases/download/v#{version}/Nergora-Ofis-Kit-#{version}-osx-arm64.app.zip",
      verified: "github.com/Nergora/nergora-office-public/"
  name "Nergora Ofis Kit"
  desc "Ücretsiz UYAP belge araçları, hukuk hesaplayıcıları ve CAdES döküman imzalama"
  homepage "https://nergora.com"

  depends_on arch: :arm64
  depends_on macos: ">= :big_sur"

  app "Nergora Ofis Kit.app"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+)$/i)
    strategy :github_latest
  end
end
