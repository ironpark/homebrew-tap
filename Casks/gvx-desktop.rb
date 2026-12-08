# Written by the release workflow of github.com/ironpark/gvx-desktop; edits
# made here are overwritten by the next release.
cask "gvx-desktop" do
  version "0.15.0"
  sha256 "6e4c97447a186505b81f8d2f0088dc23aab805c42920c2d01905d025ca030cc7"

  url "https://github.com/ironpark/gvx-desktop/releases/download/v#{version}/gvx-desktop-#{version}-macos-arm64.dmg"
  name "GVX Desktop"
  desc "Run and manage gvx sandboxes: Linux containers with no VM or daemon"
  homepage "https://github.com/ironpark/gvx-desktop"

  depends_on arch: :arm64
  depends_on macos: ">= :ventura"

  app "GVX Desktop.app"

  # Quit the running app before an upgrade or uninstall replaces it, so the
  # old version does not keep running from the replaced bundle. The app stops
  # its sandboxes as it quits (or asks first, as its settings say), and
  # Homebrew opens the new version again after an upgrade.
  uninstall quit: "io.github.ironpark.gvx-desktop"

  zap trash: "~/Library/Application Support/gvx-desktop"
end
