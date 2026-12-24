# release.yml üretir (orjinalp/clsw packaging/brew_formula.py); elle düzenleme.
class Clsw < Formula
  desc "Claude Code profilleri arasında hesap değiştirme, limit ve maliyet görüntüleme"
  homepage "https://github.com/orjinalp/clsw"
  version "1.3.8"

  on_macos do
    on_arm do
      url "https://github.com/orjinalp/clsw/releases/download/v1.3.8/clsw-macos-arm64.tar.gz"
      sha256 "9a77062f13dd3c983ad235a9ba7eca1aca8ce6d440e3ac8b6bda340ae29021a2"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/orjinalp/clsw/releases/download/v1.3.8/clsw-linux-x64.tar.gz"
      sha256 "bc82cc13dbfc1b39ca921c76f6bee584eb6a914511ddcd1e1f6d28cb09758b7f"
    end
    on_arm do
      url "https://github.com/orjinalp/clsw/releases/download/v1.3.8/clsw-linux-arm64.tar.gz"
      sha256 "cf79efec2daa806a169f75ebaa73de26083d4f48648f4becf124b36b7b1fd534"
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
