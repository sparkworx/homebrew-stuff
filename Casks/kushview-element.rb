cask "kushview-element" do
  version "1.1.1"
  sha256 "f59c2f22137d36f4bcc6c16b2293904c7d559011c70fdd9a0dda23537989cb03"

  url "https://github.com/kushview/element/releases/download/#{version}/element-#{version}-macos.dmg"
  name "Kushview Element"
  desc "Modular audio plugin host"
  homepage "https://kushview.net/element/"

  # The newest builds go to paying supporters first, and their GitHub releases
  # ship without binaries (e.g. 1.2.0). Only count releases that have a macOS DMG.
  livecheck do
    url :url
    regex(/^element[._-]v?(\d+(?:\.\d+)+)[._-]macos\.dmg$/i)
    strategy :github_releases do |json, regex|
      json.map do |release|
        next if release["draft"] || release["prerelease"]

        release["assets"]&.filter_map do |asset|
          asset["name"]&.[](regex, 1)
        end
      end.flatten.compact
    end
  end

  # Installs `/Applications/Element.app`, the same path as the unrelated
  # Matrix client cask `element`.
  conflicts_with cask: "element"
  depends_on :macos

  pkg "element-#{version}-macos.pkg"

  uninstall quit:    "net.kushview.Element",
            pkgutil: "net.kushview.pkg.Element.*"

  zap trash: [
        "~/Library/Application Support/Kushview/Element",
        "~/Library/Caches/net.kushview.Element",
        "~/Library/HTTPStorages/net.kushview.Element",
        "~/Library/Preferences/net.kushview.Element.plist",
        "~/Library/Saved Application State/net.kushview.Element.savedState",
      ],
      rmdir: "~/Library/Application Support/Kushview"
end
