class Termleaf < Formula
  desc "Live-reloading PDF viewer for the terminal, built for editing LaTeX next to it"
  homepage "https://github.com/backyardbit/termleaf"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/backyardbit/termleaf/releases/download/v0.6.1/termleaf-aarch64-apple-darwin.tar.xz"
      sha256 "dbd6ba5e7a5b10cf413edabf28725174c1728139ab7e6afa5bbcef796ebde2c6"
    end
    on_intel do
      url "https://github.com/backyardbit/termleaf/releases/download/v0.6.1/termleaf-x86_64-apple-darwin.tar.xz"
      sha256 "64e29ff04bf5dafede2180b176d8635250d669b13ea83b7bff5ae5d55ca122a0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/backyardbit/termleaf/releases/download/v0.6.1/termleaf-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "b401f32948c220bb31d7965a72ae6838b460d6b4d03cdd14aadb0882df6033da"
    end
    on_intel do
      url "https://github.com/backyardbit/termleaf/releases/download/v0.6.1/termleaf-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "fd196e336f31e1dabaaaed35191c4fcb0b753260e9cf2a4706dbdd88e2bcdd8b"
    end
  end

  def install
    bin.install "termleaf"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/termleaf --version")
  end
end
