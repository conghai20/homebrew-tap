cask "haryx" do
  version "0.3.12"
  sha256 "f99cd8613858e6ca94a205e87311476b3fb5597fdf476c36bb8e3b0b350bd622"

  url "https://github.com/conghai20/haryx/releases/download/v#{version}/HaryX-#{version}.dmg"
  name "HaryX"
  desc "Unified control center for AI coding accounts, usage and sessions"
  homepage "https://github.com/conghai20/haryx"

  # The app updates itself (HaryX › About & Updates), so brew leaves upgrades to it.
  auto_updates true
  depends_on macos: :tahoe

  app "HaryX.app"
  # The app carries its own haryx CLI; this puts it on PATH. Install either this cask or the
  # haryx formula, not both: they would link the same command.
  binary "#{appdir}/HaryX.app/Contents/Resources/bin/haryx"

  zap trash: "~/Library/Preferences/dev.haryx.app.plist"

  caveats <<~EOS
    HaryX is not notarized yet, so macOS blocks its first launch. Allow it once with:
      xattr -dr com.apple.quarantine "#{appdir}/HaryX.app"
  EOS
end
