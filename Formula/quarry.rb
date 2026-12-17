# quarry: a terminal UI for PostgreSQL, MySQL and SQLite.
# The release binaries are static, so the formula installs them as built.
class Quarry < Formula
  desc "Terminal UI for PostgreSQL, MySQL and SQLite that explains what it shows"
  homepage "https://github.com/arthurdaquinosilva/quarry"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/arthurdaquinosilva/quarry/releases/download/v0.9.2/quarry-darwin-arm64"
      sha256 "abe4f3d2fb897974d7418fee23d59a9f75359cc7fca3d92badd826532ef3193e"
    end
    on_intel do
      url "https://github.com/arthurdaquinosilva/quarry/releases/download/v0.9.2/quarry-darwin-amd64"
      sha256 "9845f9f9c2c44a655a44a89c524510910e01a61cdbc5a5d9ffaaddc03e70cf2e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/arthurdaquinosilva/quarry/releases/download/v0.9.2/quarry-linux-arm64"
      sha256 "7b0b1eb4fd7ad59615ba842be16cc09ad2a95f9e884ceb40c877c26309c28a75"
    end
    on_intel do
      url "https://github.com/arthurdaquinosilva/quarry/releases/download/v0.9.2/quarry-linux-amd64"
      sha256 "6665498f04e8b7acfdf657e856514f0e440b448f13a76a4cd1225cb09e501250"
    end
  end

  resource "man" do
    url "https://raw.githubusercontent.com/arthurdaquinosilva/quarry/v0.9.2/docs/quarry.1"
    sha256 "0dbe370fa3f6586e7f7e7a64c176fa2c034499908dc07261f528caa67ff7a928"
  end

  def install
    bin.install Dir["quarry-*"].first => "quarry"
    resource("man").stage { man1.install "quarry.1" }
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/quarry --version")
  end
end
