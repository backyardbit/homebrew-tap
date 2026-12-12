class Termleaf < Formula
  desc "Live-reloading PDF viewer for the terminal, built for editing LaTeX next to it"
  homepage "https://github.com/backyardbit/termleaf"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/backyardbit/termleaf/releases/download/v0.6.0/termleaf-aarch64-apple-darwin.tar.xz"
      sha256 "0e6fe6979ba95f8b10149f20bd0aed551f41d59d5f5e44fad15f1eec1417a898"
    end
    on_intel do
      url "https://github.com/backyardbit/termleaf/releases/download/v0.6.0/termleaf-x86_64-apple-darwin.tar.xz"
      sha256 "925329360c7e95ae9b3fc550cb04590d29021d4cf11060588a4b8573eb57f455"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/backyardbit/termleaf/releases/download/v0.6.0/termleaf-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "8be6e62b7e3ed886809d9db624f5b90dd3f3b2ac00130c6b0e7a1a6cfa8eb789"
    end
    on_intel do
      url "https://github.com/backyardbit/termleaf/releases/download/v0.6.0/termleaf-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "971e190869d7fed3080a5afed7163d7b242608197ffce26b00e274d53858fa69"
    end
  end

  def install
    bin.install "termleaf"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/termleaf --version")
  end
end
