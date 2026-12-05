cask "tessera" do
  arch arm: "arm64", intel: "x64"

  version "0.2.0"
  sha256 arm:   "84fd3085509d5c6280d72edb08ad593b513d195a1df789fa432d23fedaf966de",
         intel: "5fe974b196726846cdf00f1e1ebdfc1a4da493b21c285fca92b0953464e5128e"

  url "https://github.com/anilkeshwani/tessera/releases/download/v#{version}/Tessera-#{version}-#{arch}.dmg",
      verified: "github.com/anilkeshwani/tessera/"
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
