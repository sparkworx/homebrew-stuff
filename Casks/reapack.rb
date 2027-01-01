cask "reapack" do
  arch arm: "arm64", intel: "x86_64"

  version "1.2.6"
  sha256 arm:   "c7670f3b2e405b9037d49b1941a4d8c3762fff326cecc0c58ac4faeca171f07b",
         intel: "48b261974e36671384ca902a3b3d5a614178f40b1beb7c138c741410ea5d7d9e"

  url "https://codeberg.org/cfillion/reapack/releases/download/v#{version}/reaper_reapack-#{arch}.dylib"
  name "ReaPack"
  desc "Package manager for REAPER"
  homepage "https://reapack.com/"

  livecheck do
    url "https://codeberg.org/cfillion/reapack.git"
    regex(/^v?(\d+(?:\.\d+)+)$/i)
    strategy :git
  end

  depends_on :macos

  user_plugins = "~/Library/Application Support/REAPER/UserPlugins"

  artifact "reaper_reapack-#{arch}.dylib",
           target: "#{user_plugins}/reaper_reapack-#{arch}.dylib"

  # The dylibs are only ad-hoc signed, so REAPER refuses to load them while quarantined.
  # Strip the flag from the staged copy before it is moved into UserPlugins.
  preflight_steps do
    run "/usr/bin/xattr",
        args:           ["-d", "com.apple.quarantine", "reaper_reapack-#{arch}.dylib"],
        chdir:          ".",
        writable_paths: ["."],
        must_succeed:   false
  end

  zap trash: [
        "~/Library/Application Support/REAPER/Data/ReaPack",
        "~/Library/Application Support/REAPER/reapack.ini",
      ],
      rmdir: "~/Library/Application Support/REAPER/UserPlugins"

  caveats <<~EOS
    ReaPack was installed into REAPER's default resource folder:
      #{user_plugins}

    Restart REAPER to load it. Portable REAPER installs need the dylib copied
    into that install's own UserPlugins folder instead.
  EOS
end
