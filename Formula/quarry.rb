# quarry: a terminal UI for PostgreSQL, MySQL and SQLite.
# The release binaries are static, so the formula installs them as built.
class Quarry < Formula
  desc "Terminal UI for PostgreSQL, MySQL and SQLite that explains what it shows"
  homepage "https://github.com/arthurdaquinosilva/quarry"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/arthurdaquinosilva/quarry/releases/download/v0.10.0/quarry-darwin-arm64"
      sha256 "e0a9216dee9008b9fca3540e1abace3cece7b4c5daca0c09872506438be73ec9"
    end
    on_intel do
      url "https://github.com/arthurdaquinosilva/quarry/releases/download/v0.10.0/quarry-darwin-amd64"
      sha256 "2cca1dcb7a8bfc0b68a3ea4986ddee070e1c6355779993b6ad213714952bd38e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/arthurdaquinosilva/quarry/releases/download/v0.10.0/quarry-linux-arm64"
      sha256 "392e900dbcdb1bf3d33321849a4b607a0caf2036dca224d3406697d8e7c76cd5"
    end
    on_intel do
      url "https://github.com/arthurdaquinosilva/quarry/releases/download/v0.10.0/quarry-linux-amd64"
      sha256 "82a9663881a6335179ae30dde9dac51c00f12141f73c7bf60b089a42afaee122"
    end
  end

  resource "man" do
    url "https://raw.githubusercontent.com/arthurdaquinosilva/quarry/v0.10.0/docs/quarry.1"
    sha256 "a608412eb1e997094055d994c8cb3a32ed394f3beac49f0c73e6d1fd6b93ea7f"
  end

  def install
    bin.install Dir["quarry-*"].first => "quarry"
    resource("man").stage { man1.install "quarry.1" }
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/quarry --version")
  end
end
