# Formule Homebrew de LOOM, pour le tap munaypassaqui/homebrew-loom.
# À chaque version : mettre à jour version, url et sha256 (affichés par
# packaging/macos/make-dmg.sh). Le tar.gz est joint à la release GitHub du tag.
class Loom < Formula
  desc "Langage de live-coding musical, dans le terminal"
  homepage "https://munaypassaqui.com/loom/"
  version "0.1.0"
  url "https://github.com/mpassaqui-droid/loom/releases/download/v#{version}/loom-#{version}-macos-universal.tar.gz"
  sha256 "d63733cbd87efd220179df334ee87df0bb0b956fb8cb0dc0d807fc48a72e62b3"

  depends_on :macos

  def install
    bin.install "loom"
  end

  test do
    assert_match "loom #{version}", shell_output("#{bin}/loom --version")
  end
end
