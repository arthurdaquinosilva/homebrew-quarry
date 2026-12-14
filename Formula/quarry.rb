# quarry: a terminal UI for PostgreSQL, MySQL and SQLite.
# The release binaries are static, so the formula installs them as built.
class Quarry < Formula
  desc "Terminal UI for PostgreSQL, MySQL and SQLite that explains what it shows"
  homepage "https://github.com/arthurdaquinosilva/quarry"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/arthurdaquinosilva/quarry/releases/download/v0.7.0/quarry-darwin-arm64"
      sha256 "5170b81cd0061bfef82926e3a4c807561d99dfb9654f0fffb012df2df4d70b36"
    end
    on_intel do
      url "https://github.com/arthurdaquinosilva/quarry/releases/download/v0.7.0/quarry-darwin-amd64"
      sha256 "15a7e9ac0e2b5e5870317a4d32b0039270cb72933f8abc5f9c7a4fe6a1d91913"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/arthurdaquinosilva/quarry/releases/download/v0.7.0/quarry-linux-arm64"
      sha256 "8afb604b7651713ce9f646730fe634387b7a7cbd13ea801c7dac9878c0edf562"
    end
    on_intel do
      url "https://github.com/arthurdaquinosilva/quarry/releases/download/v0.7.0/quarry-linux-amd64"
      sha256 "0f63f59a8505dde5aed6fe2a6fd0eff917a877f2faa00663352e4f359fab55c3"
    end
  end

  resource "man" do
    url "https://raw.githubusercontent.com/arthurdaquinosilva/quarry/v0.7.0/docs/quarry.1"
    sha256 "ac2e9bc5c39ddcdc9ad26adcf6251064221db5284125bb27f81be8babbcd86ae"
  end

  def install
    bin.install Dir["quarry-*"].first => "quarry"
    resource("man").stage { man1.install "quarry.1" }
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/quarry --version")
  end
end
