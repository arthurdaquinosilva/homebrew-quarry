# quarry: a terminal UI for PostgreSQL, MySQL and SQLite.
# The release binaries are static, so the formula installs them as built.
class Quarry < Formula
  desc "Terminal UI for PostgreSQL, MySQL and SQLite that explains what it shows"
  homepage "https://github.com/arthurdaquinosilva/quarry"
  version "0.6.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/arthurdaquinosilva/quarry/releases/download/v0.6.0/quarry-darwin-arm64"
      sha256 "680887e9981095395d127f4fdca997bdb3354b7e9dac94420a12d71b2799a814"
    end
    on_intel do
      url "https://github.com/arthurdaquinosilva/quarry/releases/download/v0.6.0/quarry-darwin-amd64"
      sha256 "2921029a8f11e5fb6f29e95b141a5892234c886336d85f05e421934e4a39c9a3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/arthurdaquinosilva/quarry/releases/download/v0.6.0/quarry-linux-arm64"
      sha256 "be11864e3e1e5c1c18ebf94b96d03741b6eb387dc095d85e94d19dc7a3d07a6e"
    end
    on_intel do
      url "https://github.com/arthurdaquinosilva/quarry/releases/download/v0.6.0/quarry-linux-amd64"
      sha256 "efc6c040ab8b16a36943b2c9eb09fb265765d7d8affb240229d637c3f8070b61"
    end
  end

  resource "man" do
    url "https://raw.githubusercontent.com/arthurdaquinosilva/quarry/v0.6.0/docs/quarry.1"
    sha256 "49495eeec6c5ae5e08573f7f6bea9ea558b3b4164189aefd0c00596a93e0419b"
  end

  def install
    bin.install Dir["quarry-*"].first => "quarry"
    resource("man").stage { man1.install "quarry.1" }
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/quarry --version")
  end
end
