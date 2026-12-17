# quarry: a terminal UI for PostgreSQL, MySQL and SQLite.
# The release binaries are static, so the formula installs them as built.
class Quarry < Formula
  desc "Terminal UI for PostgreSQL, MySQL and SQLite that explains what it shows"
  homepage "https://github.com/arthurdaquinosilva/quarry"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/arthurdaquinosilva/quarry/releases/download/v0.9.1/quarry-darwin-arm64"
      sha256 "a3a7f703e875a1df3fb26214eed7b01a35bd9caa826c9af317774c4059dacfaf"
    end
    on_intel do
      url "https://github.com/arthurdaquinosilva/quarry/releases/download/v0.9.1/quarry-darwin-amd64"
      sha256 "8d0f3688f58fca7f35be4a666d99f6afb9f40fa6a2cea7734e3a83ac88e922b3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/arthurdaquinosilva/quarry/releases/download/v0.9.1/quarry-linux-arm64"
      sha256 "37f19d08debb88f5f546533accfcc6daadfa4994119be592e34c06b247c98454"
    end
    on_intel do
      url "https://github.com/arthurdaquinosilva/quarry/releases/download/v0.9.1/quarry-linux-amd64"
      sha256 "8cd931210ab9566318da4a203f03a09148469d4adff776fb0266b4995bd33fda"
    end
  end

  resource "man" do
    url "https://raw.githubusercontent.com/arthurdaquinosilva/quarry/v0.9.1/docs/quarry.1"
    sha256 "b983dab1d1ada2d626377f3f64f391535f7b17673cdfd17692b99e11a67ab8fa"
  end

  def install
    bin.install Dir["quarry-*"].first => "quarry"
    resource("man").stage { man1.install "quarry.1" }
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/quarry --version")
  end
end
