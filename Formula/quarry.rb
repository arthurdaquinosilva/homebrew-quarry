# quarry: a terminal UI for PostgreSQL, MySQL and SQLite.
# The release binaries are static, so the formula installs them as built.
class Quarry < Formula
  desc "Terminal UI for PostgreSQL, MySQL and SQLite that explains what it shows"
  homepage "https://github.com/arthurdaquinosilva/quarry"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/arthurdaquinosilva/quarry/releases/download/v0.12.0/quarry-darwin-arm64"
      sha256 "3b3418e82a44155f4be737fbf49599cfab9951cc6cef88839a9fb2bb16e6ec92"
    end
    on_intel do
      url "https://github.com/arthurdaquinosilva/quarry/releases/download/v0.12.0/quarry-darwin-amd64"
      sha256 "f4cab4e4103af395eca64cb44e386f09370fdd778b2f1b7ed0ca7f57c367a37f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/arthurdaquinosilva/quarry/releases/download/v0.12.0/quarry-linux-arm64"
      sha256 "0741803934d462b84a7820a2b88e65e14cb83c512a86ce35e4f8fe1316428b1b"
    end
    on_intel do
      url "https://github.com/arthurdaquinosilva/quarry/releases/download/v0.12.0/quarry-linux-amd64"
      sha256 "0609fe0bad7009de58926103a8679a56ea544faccea626d3759948f3812759d6"
    end
  end

  resource "man" do
    url "https://raw.githubusercontent.com/arthurdaquinosilva/quarry/v0.12.0/docs/quarry.1"
    sha256 "9991da77b2e3639308ce2826019d1bd6cbe5517bd2849125b0c6225590bc8e59"
  end

  def install
    bin.install Dir["quarry-*"].first => "quarry"
    resource("man").stage { man1.install "quarry.1" }
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/quarry --version")
  end
end
