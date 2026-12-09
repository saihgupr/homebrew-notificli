cask "notificli" do
  version "1.4.2"
  sha256 "ddac2224c9f802da25777251b87135992f1299dd269d452335ef6377e70ab0a8"

  url "https://github.com/saihgupr/NotifiCLI/releases/download/v#{version}/NotifiCLI.dmg"
  name "NotifiCLI"
  desc "Command-line tool for macOS notifications"
  homepage "https://github.com/saihgupr/NotifiCLI"

  app "NotifiCLI.app"
  binary "#{appdir}/NotifiCLI.app/Contents/MacOS/notificli", target: "notificli"

  postflight_steps do
    run "xattr", args: ["-cr", "{{appdir}}/NotifiCLI.app"]
  end

  zap trash: "~/Library/Application Support/NotifiCLI"
end
