# quarry: a terminal UI for PostgreSQL, MySQL and SQLite.
# The release binaries are static, so the formula installs them as built.
class Quarry < Formula
  desc "Terminal UI for PostgreSQL, MySQL and SQLite that explains what it shows"
  homepage "https://github.com/arthurdaquinosilva/quarry"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/arthurdaquinosilva/quarry/releases/download/v0.10.1/quarry-darwin-arm64"
      sha256 "4ed14ebda892089011781ad6041e124d73e9035efeb7803bc1265aac581fd191"
    end
    on_intel do
      url "https://github.com/arthurdaquinosilva/quarry/releases/download/v0.10.1/quarry-darwin-amd64"
      sha256 "03f0582e0558a3bcc52fc6ea820905ae980f4f0bb89e7a2566e3377619665cb0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/arthurdaquinosilva/quarry/releases/download/v0.10.1/quarry-linux-arm64"
      sha256 "900b191915c9084d3f6f4093a8b3b586f20f3cc7cd09b468405c20606222d024"
    end
    on_intel do
      url "https://github.com/arthurdaquinosilva/quarry/releases/download/v0.10.1/quarry-linux-amd64"
      sha256 "2b309064bf59d86697294a7c7dd0f4aae0d29d0db620a15516a8be675a99d666"
    end
  end

  resource "man" do
    url "https://raw.githubusercontent.com/arthurdaquinosilva/quarry/v0.10.1/docs/quarry.1"
    sha256 "582484af5a1fb83ae16166ae5fcb7ea257539d2fea05ada389e6ee0e1e4460f5"
  end

  def install
    bin.install Dir["quarry-*"].first => "quarry"
    resource("man").stage { man1.install "quarry.1" }
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/quarry --version")
  end
end
