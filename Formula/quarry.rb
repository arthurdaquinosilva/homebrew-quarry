# quarry: a terminal UI for PostgreSQL, MySQL and SQLite.
# The release binaries are static, so the formula installs them as built.
class Quarry < Formula
  desc "Terminal UI for PostgreSQL, MySQL and SQLite that explains what it shows"
  homepage "https://github.com/arthurdaquinosilva/quarry"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/arthurdaquinosilva/quarry/releases/download/v0.11.0/quarry-darwin-arm64"
      sha256 "a59fa81752539236adacef89a6b804806c3aefb8956d851647fd718864219ea7"
    end
    on_intel do
      url "https://github.com/arthurdaquinosilva/quarry/releases/download/v0.11.0/quarry-darwin-amd64"
      sha256 "09371ff98792b924fc80efe4bec5452f28ef8def02defec0e28b05f1b1fa924b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/arthurdaquinosilva/quarry/releases/download/v0.11.0/quarry-linux-arm64"
      sha256 "2a345ab89e72e4cb2dbdbde3746510caa71b9978232f168a7b0050d6fbaa7951"
    end
    on_intel do
      url "https://github.com/arthurdaquinosilva/quarry/releases/download/v0.11.0/quarry-linux-amd64"
      sha256 "6ffcbaaf039ecebdca09458bf7b75f28ddcb3221994a97fabeadc15749ad042f"
    end
  end

  resource "man" do
    url "https://raw.githubusercontent.com/arthurdaquinosilva/quarry/v0.11.0/docs/quarry.1"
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
