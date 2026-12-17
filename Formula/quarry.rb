# quarry: a terminal UI for PostgreSQL, MySQL and SQLite.
# The release binaries are static, so the formula installs them as built.
class Quarry < Formula
  desc "Terminal UI for PostgreSQL, MySQL and SQLite that explains what it shows"
  homepage "https://github.com/arthurdaquinosilva/quarry"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/arthurdaquinosilva/quarry/releases/download/v0.9.0/quarry-darwin-arm64"
      sha256 "c2d452dd4f4b5bf1e9ee02720540712d977d00c25fac6e16c1fe0f0b94048133"
    end
    on_intel do
      url "https://github.com/arthurdaquinosilva/quarry/releases/download/v0.9.0/quarry-darwin-amd64"
      sha256 "0ebaaecbda5bc4b28fa32690276bbc57703e2c636c350df5ab6ef51ee3e8f752"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/arthurdaquinosilva/quarry/releases/download/v0.9.0/quarry-linux-arm64"
      sha256 "f0374cc0684fa5c2813fe0de7db756a0d4c7309835de8e459ccbf862232fa766"
    end
    on_intel do
      url "https://github.com/arthurdaquinosilva/quarry/releases/download/v0.9.0/quarry-linux-amd64"
      sha256 "a31db9416c5b0a1d65ec0cbcc897976ff3829960a7495b1dbde00e769b4890f3"
    end
  end

  resource "man" do
    url "https://raw.githubusercontent.com/arthurdaquinosilva/quarry/v0.9.0/docs/quarry.1"
    sha256 "2d7bccb51cff5f51921db503933e40c1dc39c8b0e33068d215a3d80a99f706dc"
  end

  def install
    bin.install Dir["quarry-*"].first => "quarry"
    resource("man").stage { man1.install "quarry.1" }
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/quarry --version")
  end
end
