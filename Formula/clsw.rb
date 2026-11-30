# release.yml üretir (orjinalp/clsw packaging/brew_formula.py); elle düzenleme.
class Clsw < Formula
  desc "Claude Code profilleri arasında hesap değiştirme, limit ve maliyet görüntüleme"
  homepage "https://github.com/orjinalp/clsw"
  version "1.3.6"

  on_macos do
    on_arm do
      url "https://github.com/orjinalp/clsw/releases/download/v1.3.6/clsw-macos-arm64.tar.gz"
      sha256 "04cf7c16d740da2d903492674722b68d97fd56f5bfa09f645b888e542df7323c"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/orjinalp/clsw/releases/download/v1.3.6/clsw-linux-x64.tar.gz"
      sha256 "3e20527d6a93f12820a803a2d031aa8bf6fb1c25f73bf47eb69bd4c13745186d"
    end
    on_arm do
      url "https://github.com/orjinalp/clsw/releases/download/v1.3.6/clsw-linux-arm64.tar.gz"
      sha256 "75e2e93dd0bfa3bf4e06474fa779bbf3f89b4b1a7bd54dc0ae246d412b9a5a2a"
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
