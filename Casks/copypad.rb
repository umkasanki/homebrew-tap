# Homebrew Cask for CopyPad — lives in umkasanki/homebrew-tap as
# Casks/copypad.rb. The release workflow does NOT update it: after a release
# is published, set `version` and `sha256` (of the release .dmg) here by hand,
# then commit and push this tap.
#
# Install (users):
#   brew tap umkasanki/tap
#   brew trust umkasanki/tap        # third-party taps must be trusted once
#   brew install --cask copypad
cask "copypad" do
  version "0.1.0"
  sha256 "dc9c05f277e209e4bf4a16a9b98f8707199b382de6a6c633e34959aa4c50b339"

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
