# Homebrew Cask for CopyPad — lives in umkasanki/homebrew-tap as
# Casks/copypad.rb. The CopyPad release workflow bumps `version` and `sha256`
# only (when the TAP_TOKEN secret is set); change anything else here by hand.
#
# Install (users):
#   brew tap umkasanki/tap
#   brew trust umkasanki/tap        # third-party taps must be trusted once
#   brew install --cask copypad
cask "copypad" do
  version "0.2.3"
  sha256 "3fa52de7888349c18291a1f4be388239029bf4cf5dbb7f2172ddd1ff70be933d"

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
