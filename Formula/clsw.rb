# release.yml üretir (orjinalp/clsw packaging/brew_formula.py); elle düzenleme.
class Clsw < Formula
  desc "Claude Code profilleri arasında hesap değiştirme, limit ve maliyet görüntüleme"
  homepage "https://github.com/orjinalp/clsw"
  version "1.3.7"

  on_macos do
    on_arm do
      url "https://github.com/orjinalp/clsw/releases/download/v1.3.7/clsw-macos-arm64.tar.gz"
      sha256 "8065d3f90256227a5eb59846b5dbfb23c73dbb2d7141ccffbf2285e35e930396"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/orjinalp/clsw/releases/download/v1.3.7/clsw-linux-x64.tar.gz"
      sha256 "6edb0413ecd826380f7552c0aba579f8b31eacd66a8e581ae6182961cd83f84c"
    end
    on_arm do
      url "https://github.com/orjinalp/clsw/releases/download/v1.3.7/clsw-linux-arm64.tar.gz"
      sha256 "5ea10b58a885827c50e6a1c55505296aa72a7aa999120139ccbe1905eae6e39c"
    end
  end

  def install
    # Arşiv clsw/ klasörüdür (program + _internal/); Homebrew içine girip açar.
    libexec.install Dir["*"]
    bin.install_symlink libexec/"clsw"
    bin.install_symlink libexec/"clsw" => "claudeswap"
  end

  test do
    assert_match "v#{version}", shell_output("#{bin}/clsw version")
  end
end
