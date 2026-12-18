cask "secretariat" do
  version "1.30.2"
  sha256 "932a41b793d0c175138b3dcb9c86210cbb684c20c920e995a37b79f8de4113c5"

  url "https://secretariat.moinsen.dev/Secretariat-#{version}.zip"
  name "Secretariat"
  desc "Keeps API keys for coding agents: they use your keys without reading them"
  homepage "https://secretariat.moinsen.dev/"

  livecheck do
    url "https://secretariat.moinsen.dev/appcast.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Secretariat.app"
  binary "#{appdir}/Secretariat.app/Contents/MacOS/Secretariat", target: "secretariat"

  caveats <<~EOS
    Open Secretariat once to set it up. The command line tool is `secretariat`;
    Claude Code and Codex start your programs with `secretariat run PROFILE -- COMMAND`.
    14 days to try everything, then a license: https://secretariat.moinsen.dev/#pricing
  EOS
end
