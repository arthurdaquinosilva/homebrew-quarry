# quarry: a terminal UI for PostgreSQL, MySQL and SQLite.
# The release binaries are static, so the formula installs them as built.
class Quarry < Formula
  desc "Terminal UI for PostgreSQL, MySQL and SQLite that explains what it shows"
  homepage "https://github.com/arthurdaquinosilva/quarry"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/arthurdaquinosilva/quarry/releases/download/v0.8.0/quarry-darwin-arm64"
      sha256 "7f99a8347dc4365424af8e4b5676233732d20bd4811a22edf710d07591e83dee"
    end
    on_intel do
      url "https://github.com/arthurdaquinosilva/quarry/releases/download/v0.8.0/quarry-darwin-amd64"
      sha256 "bbf72e742c3e346307ecdce25a11f8fffcc1871a0f009b90bee44cd2ca3db0d6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/arthurdaquinosilva/quarry/releases/download/v0.8.0/quarry-linux-arm64"
      sha256 "5f860ff623b1902b60fb25da79eec1dc221c495de75a8093faef061f0041d33b"
    end
    on_intel do
      url "https://github.com/arthurdaquinosilva/quarry/releases/download/v0.8.0/quarry-linux-amd64"
      sha256 "26dfac27b1a17874ebcc8cf9f6f492ebd169f7530732322395b1e04bb0ef8243"
    end
  end

  resource "man" do
    url "https://raw.githubusercontent.com/arthurdaquinosilva/quarry/v0.8.0/docs/quarry.1"
    sha256 "be4140ebab0c9fe4d27d764267a610f1b3ff4938c08fdd99d4d816f64cb6b40f"
  end

  def install
    bin.install Dir["quarry-*"].first => "quarry"
    resource("man").stage { man1.install "quarry.1" }
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/quarry --version")
  end
end
