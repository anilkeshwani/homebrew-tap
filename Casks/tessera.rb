cask "tessera" do
  arch arm: "arm64", intel: "x64"

  version "0.8.0"
  sha256 arm:   "bd5b98299c531af73efac52fdb03f7388ccd23289f497e3253e745b35931ad32",
         intel: "fa5fb223290697a7b4102c148ee0580128549b37a6a126c94ac60a57721c4c8c"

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
