# Written by the release workflow of github.com/ironpark/gvx-desktop; edits
# made here are overwritten by the next release.
cask "gvx-desktop" do
  version "0.17.0"
  sha256 "61226592d9563b28b649f4e3252cead0abc6ef2565affacf99240f51e7a75704"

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
