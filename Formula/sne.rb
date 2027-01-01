# Written by packaging/update-manifests.ps1. Do not edit by hand.
class Sne < Formula
  desc "Simple Node Environment: a fast Node.js version manager"
  homepage "https://sne-sh.github.io/sne/"
  version "0.1.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/sne-sh/sne/releases/download/0.1.1/sne-0.1.1-aarch64-apple-darwin.tar.gz"
      sha256 "f7693ba008ad204bd93e38d47a1e19c76e186721b71a782f04ee3aef654e5cd9"
    end
    on_intel do
      url "https://github.com/sne-sh/sne/releases/download/0.1.1/sne-0.1.1-x86_64-apple-darwin.tar.gz"
      sha256 "bb61d31f67871680a521f4f5170172244474d344f4f6f20f24c0969e5d621296"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sne-sh/sne/releases/download/0.1.1/sne-0.1.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "fe61fa27d942765a213b5125e131fde2c95e07e7ce4d5e67fbe99346f3a795a4"
    end
    on_intel do
      url "https://github.com/sne-sh/sne/releases/download/0.1.1/sne-0.1.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b486808536bdc98aec261adddb338336fd9f2d0e2856efd6d9f6bfcc8bce0b69"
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
