cask "tessera" do
  arch arm: "arm64", intel: "x64"

  version "0.10.0"
  sha256 arm:   "827d9a08fc20120c2907dbc7609cb83056d29396bed0d4ce267ed1a7d0c93f28",
         intel: "944445ab418c3050e26ac67028156b0c752f3c8ea8111b0cf8918711ab0c7d93"

  url "https://github.com/anilkeshwani/tessera/releases/download/v#{version}/Tessera-#{version}-#{arch}.dmg"
  name "Tessera"
  desc "Notes app for folders of Markdown files"
  homepage "https://keshwani.io/projects/tessera/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "Tessera.app"

  # Tessera is not notarized, so macOS would refuse a quarantined copy.
  preflight_steps do
    run "/usr/bin/xattr",
        args:           ["-dr", "com.apple.quarantine", "Tessera.app"],
        chdir:          ".",
        writable_paths: ["Tessera.app"]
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
