cask "hoppery" do
  version "1.0"
  sha256 "9b138cb3e69c245cc056c25f931707aa5a1cf1e1fc8fd80d199892176d2fc06e"

  url "https://github.com/benjaminhuebner/Hoppery/releases/download/v#{version}/Hoppery.dmg"
  name "Hoppery"
  desc "App store for browsing, installing and updating Homebrew casks"
  homepage "https://hoppery.benjaminhuebner.com/"

  livecheck do
    url "https://github.com/benjaminhuebner/Hoppery/releases/latest/download/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Hoppery.app"

  zap launchctl: [
        "com.benjaminhuebner.Hoppery.agent",
        "com.benjaminhuebner.Hoppery.helper",
      ],
      trash:     [
        "~/Library/Application Support/Hoppery",
        "~/Library/Caches/com.benjaminhuebner.Hoppery",
        "~/Library/Caches/com.benjaminhuebner.Hoppery.agent",
        "~/Library/HTTPStorages/com.benjaminhuebner.Hoppery",
        "~/Library/HTTPStorages/com.benjaminhuebner.Hoppery.agent",
        "~/Library/HTTPStorages/com.benjaminhuebner.Hoppery.agent.binarycookies",
        "~/Library/HTTPStorages/com.benjaminhuebner.Hoppery.binarycookies",
        "~/Library/Preferences/com.benjaminhuebner.Hoppery.plist",
        "~/Library/Saved Application State/com.benjaminhuebner.Hoppery.savedState",
      ]

  caveats <<~EOS
    To remove Hoppery together with its helper and the password it keeps, choose
    Uninstall Hoppery… in the Hoppery menu instead of running brew uninstall.
  EOS
end
