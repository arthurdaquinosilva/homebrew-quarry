# quarry: a terminal UI for PostgreSQL, MySQL and SQLite.
# The release binaries are static, so the formula installs them as built.
class Quarry < Formula
  desc "Terminal UI for PostgreSQL, MySQL and SQLite that explains what it shows"
  homepage "https://github.com/arthurdaquinosilva/quarry"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/arthurdaquinosilva/quarry/releases/download/v0.11.1/quarry-darwin-arm64"
      sha256 "027a34950349fd6a08c477376488003118ce6a62a6066fffd802daacf1e5c7c5"
    end
    on_intel do
      url "https://github.com/arthurdaquinosilva/quarry/releases/download/v0.11.1/quarry-darwin-amd64"
      sha256 "07038502c87f855b32558f22d5f0c0de4ea8eef34c498dad7fa25d3a4bddd264"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/arthurdaquinosilva/quarry/releases/download/v0.11.1/quarry-linux-arm64"
      sha256 "7a2c85e6db633096c2f0e776cd2eadef1842485e31c8df40f9b14d80d00f342a"
    end
    on_intel do
      url "https://github.com/arthurdaquinosilva/quarry/releases/download/v0.11.1/quarry-linux-amd64"
      sha256 "0b09bef76340929f0d466c86ebff5af5549b0e3c5da2399bd3c00802f021cef3"
    end
  end

  resource "man" do
    url "https://raw.githubusercontent.com/arthurdaquinosilva/quarry/v0.11.1/docs/quarry.1"
    sha256 "99454d7da9be9d4b24b5c8d0edd7a3a8df02eb75b6c00d39ae47bd996254d5b3"
  end

  def install
    bin.install Dir["quarry-*"].first => "quarry"
    resource("man").stage { man1.install "quarry.1" }
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/quarry --version")
  end
end
