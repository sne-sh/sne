# Written by packaging/update-manifests.ps1. Do not edit by hand.
class Sne < Formula
  desc "Simple Node Environment: a fast Node.js version manager"
  homepage "https://sne-sh.github.io/sne/"
  version "0.1.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/sne-sh/sne/releases/download/0.1.2/sne-0.1.2-aarch64-apple-darwin.tar.gz"
      sha256 "12f2cdbf013f31cc217ff80a4be8eedc84e62d95cb61819335c5e672e7285ffb"
    end
    on_intel do
      url "https://github.com/sne-sh/sne/releases/download/0.1.2/sne-0.1.2-x86_64-apple-darwin.tar.gz"
      sha256 "8ab1fff47e8fd14b308367edef2b4bb795298bf77bd81b38af63596048166f5f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sne-sh/sne/releases/download/0.1.2/sne-0.1.2-aarch64-unknown-linux-musl.tar.gz"
      sha256 "889a3abc70dca90ca8a4304ead50c6fec0aa95b703771e955f0d91ddd0418925"
    end
    on_intel do
      url "https://github.com/sne-sh/sne/releases/download/0.1.2/sne-0.1.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "1096837d6ae48c9a1beb0f3e843859032f62d2b26bfc2544612a69e9bdd7d442"
    end
  end

  def install
    bin.install "sne"
  end

  def caveats
    <<~EOS
      Add the setup line to your shell profile, then open a new terminal:
        bash, zsh:  eval "$(sne env --use-on-cd)"
        fish:       sne env --use-on-cd | source
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sne --version")
  end
end
