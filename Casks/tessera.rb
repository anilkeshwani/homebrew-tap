cask "tessera" do
  arch arm: "arm64", intel: "x64"

  version "0.1.0"
  sha256 arm:   "4d1d1a564c5ceb63ce7359a17fce9d3ade4fa7e8785c6d52be8c29b65a545586",
         intel: "d62b7e41780f705206821db03c1e1e9ce094395096a65d23617bc0cd6c43289c"

  url "https://github.com/anilkeshwani/tessera/releases/download/v#{version}/Tessera-#{version}-#{arch}.dmg",
      verified: "github.com/anilkeshwani/tessera/"
  name "Tessera"
  desc "Notes app for folders of Markdown files"
  homepage "https://keshwani.io/projects/tessera/"

  livecheck do
    url :url
    strategy :github_latest
  end

  app "Tessera.app"

  # Tessera is not notarized, so macOS would refuse the quarantined copy.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Tessera.app"]
  end

  zap trash: [
    "~/Library/Application Support/tessera",
    "~/Library/Preferences/io.keshwani.tessera.plist",
    "~/Library/Saved Application State/io.keshwani.tessera.savedState",
  ]

  caveats <<~EOS
    Tessera is open source and built from https://github.com/anilkeshwani/tessera.
    It is not notarized by Apple, so this cask removes the quarantine flag
    from the installed app. Checksums for every release are published as
    SHA256SUMS.txt on the GitHub release.
  EOS
end
