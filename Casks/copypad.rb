# Homebrew Cask for CopyPad — lives in umkasanki/homebrew-tap as
# Casks/copypad.rb. The CopyPad release workflow bumps `version` and `sha256`
# only (when the TAP_TOKEN secret is set); change anything else here by hand.
#
# Install (users):
#   brew tap umkasanki/tap
#   brew trust umkasanki/tap        # third-party taps must be trusted once
#   brew install --cask copypad
cask "copypad" do
  version "0.2.1"
  sha256 "a6e4638eb65f38bd7f11a6d4be1ba7a376722a4a598e7c97bcf1f36d8fad1e43"

  url "https://github.com/umkasanki/CopyPad/releases/download/v#{version}/CopyPad-#{version}.dmg"
  name "CopyPad"
  desc "CLI command notes in Markdown, each command copied with one click"
  homepage "https://github.com/umkasanki/CopyPad"

  depends_on macos: :sonoma

  app "CopyPad.app"

  # Signed ad hoc, not notarized: without this Gatekeeper refuses the first
  # launch.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/CopyPad.app"]
  end

  uninstall quit: "local.copypad.CopyPad"

  # The notes in ~/Documents/CopyPad are the user's own files and stay.
  zap trash: "~/Library/Preferences/local.copypad.CopyPad.plist"
end
