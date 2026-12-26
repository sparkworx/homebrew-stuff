cask "rew@beta" do
  os macos: "macos", linux: "linux"
  bundle_type = on_system_conditional linux: "AMD64_"

  version "5.40,157"
  sha256 arm:          "96c5d732a4bd7362a3e6e69bdbb65adc0ddb8b2d149f4371a7c1f05f00837aa1",
         intel:        "96c5d732a4bd7362a3e6e69bdbb65adc0ddb8b2d149f4371a7c1f05f00837aa1",
         x86_64_linux: "c77b78517b560a9a8ec572a34f5e4d0b070764dbac8581a91f8927f1caecc4a2"

  on_macos do
    url "https://www.roomeqwizard.com/installers/REW_#{os}_#{version.csv.first.dots_to_underscores}_beta_#{version.csv.second}-api.dmg"

    installer script: {
      executable: "#{staged_path}/REW Installer-api.app/Contents/MacOS/JavaApplicationStub",
      args:       [
        "-q",
        "-Dinstall4j.debug=false",
        "-Dinstall4j.suppressStdout=true",
        "-Vsys.symlinkDir=#{HOMEBREW_PREFIX}/bin",
        "-Vsys.installationDir=#{appdir}/REW",
        "-VaddToDockAction$Boolean=false",
        "-VcreateDesktopLinkAction$Boolean=false",
      ],
    }

    uninstall script: {
      executable: "#{appdir}/REW/REW Uninstaller.app/Contents/MacOS/JavaApplicationStub",
      args:       [
        "-q",
        "-Dinstall4j.debug=false",
        "-Dinstall4j.suppressStdout=true",
      ],
    }

    zap trash: [
      "~/Library/Logs/REW",
      "~/Library/Preferences/com.install4j.4549-9647-2313-4375.uninstaller.plist",
      "~/Library/Saved Application State/roomeqwizard.launcher.savedState",
    ]
  end
  on_linux do
    url "https://www.roomeqwizard.com/installers/REW_#{os}_AMD64_#{version.csv.first.dots_to_underscores}_beta_#{version.csv.second}-api.sh"

    depends_on arch: :x86_64

    installer script: {
      executable:   "REW_#{os}_AMD64_#{version.csv.first.dots_to_underscores}_beta_#{version.csv.second}-api.sh",
      args:         [
        "-q",
        "-Dinstall4j.suppressStdout=true",
        "-Dinstall4j.debug=false",
        "-Vopengl$Boolean=true",
        "-Vsys.symlinkDir=#{HOMEBREW_PREFIX}/bin",
        "-Vsys.installationDir=#{appdir}/REW",
        "-VexecutionLauncherAction$Boolean=false",
      ],
      print_stderr: false,
    }

    uninstall script: {
      executable:   "#{appdir}/REW/uninstall",
      args:         [
        "-q",
        "-Dinstall4j.suppressStdout=true",
        "-Dinstall4j.debug=false",
      ],
      print_stderr: false,
    }

    zap trash: [
      "~/.java/.userPrefs/room eq wizard",
      "~/REW",
    ]
  end

  name "REW"
  name "Room EQ Wizard"
  desc "Record, visualise and measure audio"
  homepage "https://www.avnirvana.com/threads/rew-api-beta-releases.12981/"

  # Beta builds are announced in the forum thread above, but every installer is
  # also listed in the installers directory index alongside the stable ones.
  # The app's own update check reads https://www.roomeqwizard.com/rewversion.txt
  # (first line e.g. "5.40 beta 157"), which only ever names the newest build.
  livecheck do
    url "https://www.roomeqwizard.com/installers/"
    regex(/href=.*?REW[._-]#{os}[._-]#{bundle_type}v?(\d+(?:[._-]\d+)+)[._-]beta[._-](\d+)(?:-api)?\.(?:dmg|sh)/i)
    strategy :page_match do |page, regex|
      page.scan(regex).map do |match|
        major_minor = match[0].tr("_", ".")
        "#{major_minor},#{match[1]}"
      end
    end
  end

  auto_updates true
  # Same install4j application ID and install location (`/Applications/REW`)
  # as the stable cask.
  conflicts_with cask: "rew"
end
