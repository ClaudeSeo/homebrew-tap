cask "hermes-relay" do
  version "0.0.4"
  sha256 "06c25ef71687ae791e2959c602b75344242d931e0a4e03256506c327942465f8"

  url "https://github.com/ClaudeSeo/homebrew-tap/releases/download/hermes-relay-v#{version}/hermes-relay-#{version}-darwin-arm64.dmg"
  name "Hermes Relay"
  desc "Menu bar relay for Hermes dev jobs, Calendar, Reminders, and browser scripts"
  homepage "https://github.com/ClaudeSeo/homebrew-tap"

  livecheck do
    url "https://github.com/ClaudeSeo/homebrew-tap.git"
    regex(/^hermes-relay-v(\d+(?:\.\d+)+)$/i)
  end

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "HermesRelay.app"

  postflight do
    system_command "/bin/launchctl",
                   args:         ["kickstart", "-k", "gui/#{Process.uid}/me.clud.hermes-relay"],
                   must_succeed: false
  end

  uninstall quit: "me.clud.hermes-relay"

  zap trash: [
    "~/Library/Caches/me.clud.hermes-relay",
    "~/Library/Preferences/me.clud.hermes-relay.plist",
    "~/Library/Saved Application State/me.clud.hermes-relay.savedState",
  ]
end
