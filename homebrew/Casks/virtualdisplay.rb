cask "virtualdisplay" do
  version "0.1.0"
  # Pinned by scripts/release.sh from the exact zip it built; the repository
  # carries `sha256 :no_check` as the placeholder between releases.
  sha256 "faca20ff67debde39a3fdc5e06eb87dc5d3e4dd2ae9182b51f074cc47839a84e"

  # The app is released from the MAIN repository (primelab-foundation/virtualdisplay);
  # this tap repository holds only the cask definition.
  url "https://github.com/PrimeLab-Foundation/VirtualDisplay/releases/download/v#{version}/VirtualDisplay-#{version}.zip"
  name "VirtualDisplay"
  desc "Extra virtual display streamed over the LAN to a Raspberry Pi touch monitor"
  homepage "https://github.com/PrimeLab-Foundation/VirtualDisplay"

  depends_on macos: ">= :sonoma"
  depends_on arch: :arm64

  app "VirtualDisplay.app"

  uninstall quit: "com.primelab.virtualdisplay"

  caveats <<~EOS
    VirtualDisplay is NOT notarized by Apple — this project has no paid Apple
    Developer account, so the app is signed with its own self-signed identity.
    macOS therefore blocks it the first time you open it. To allow it once:

      * In Finder, open /Applications, right-click (or Control-click)
        VirtualDisplay, choose Open, then confirm Open in the dialog. Or:
      * Try to open it, then go to System Settings > Privacy & Security,
        scroll down, and click "Open Anyway".

    Then grant both permissions, which macOS prompts for on first use:

      * Screen Recording (System Settings > Privacy & Security > Screen Recording)
        — lets ScreenCaptureKit capture the virtual display's frames.
      * Accessibility (System Settings > Privacy & Security > Accessibility)
        — lets the app inject touch input from the monitor as pointer events.

    On macOS 15 and later, also allow the Local Network prompt: Bonjour
    discovery and the video stream are silently blocked until you do.

    The receiver side runs on a Raspberry Pi attached to the ViewSonic TD1655.
    Install it with pi/install-pi.sh, following pi/README.md in the source
    repository: https://github.com/PrimeLab-Foundation/VirtualDisplay
  EOS

  zap trash: [
    "~/Library/Preferences/com.primelab.virtualdisplay.plist",
    "~/Library/Saved Application State/com.primelab.virtualdisplay.savedState",
  ]
end
