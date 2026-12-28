cask "tessera" do
  arch arm: "arm64", intel: "x64"

  version "0.7.0"
  sha256 arm:   "cbbf8ed7ce5e74773e8b207a355f335f03dcbd8b40171cead026d6b4c8a7661f",
         intel: "e2f6cf134b3c462edc74ba17a5aae9f3e512d9fe6e0b8e1ec01b3df964876bde"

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
