class Pawmenade < Formula
  desc "Pixel-art dog or cat that lives on top of the Dock"
  homepage "https://github.com/hurshhazari/Pawmenade"
  url "https://github.com/hurshhazari/Pawmenade/releases/download/v1.0.0/pawmenade-1.0.0.tar.gz"
  sha256 "a696350cf8041b2a9c64ec1fc2fe89cf0a723924097d7acdf53421892705b271"
  # The code is MIT. The pet art is all rights reserved: see LICENSE-ART.md.
  license :cannot_represent

  depends_on macos: :monterey

  def install
    # Homebrew has its own sandbox, and Swift's can't run inside it.
    system "bash", "build.sh", "app", "--disable-sandbox"
    prefix.install "Pawmenade.app"
  end

  def caveats
    <<~EOS
      To open Pawmenade:
        open #{opt_prefix}/Pawmenade.app

      After an upgrade, quit Pawmenade from the pet's face in the menu bar and open it again.
    EOS
  end

  test do
    assert_path_exists prefix/"Pawmenade.app/Contents/MacOS/Pawmenade"
    system "codesign", "--verify", "--strict", prefix/"Pawmenade.app"
  end
end
