class Capybara < Formula
  desc "Add borders to photos, and compress, convert, resize and rotate them"
  homepage "https://github.com/sincerefly/capybara"
  version "0.7.0"
  license "MIT"

  depends_on "exiftool"
  depends_on "heydeer/tap/slimdeer"
  depends_on "jpeg-turbo"
  depends_on "libheif"
  depends_on "librsvg"
  depends_on "oxipng"
  depends_on "webp"

  on_macos do
    on_arm do
      url "https://github.com/sincerefly/capybara/releases/download/v0.7.0/capybara-darwin-arm64.tar.gz"
      sha256 "538950420219f384a3ab45b477b4aa49fbb42d0715a8b226f8c7a5f3c1dab6d0"
    end
    on_intel do
      url "https://github.com/sincerefly/capybara/releases/download/v0.7.0/capybara-darwin-amd64.tar.gz"
      sha256 "777a8d60234f35228af8dbf38962fab3fcd94809a81189bd5e0c52bbf7cf740c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sincerefly/capybara/releases/download/v0.7.0/capybara-linux-arm64.tar.gz"
      sha256 "1c4e689ca6f7195ac496a709487ff0b82ca19135a27da4e8424e86d5b740e731"
    end
    on_intel do
      url "https://github.com/sincerefly/capybara/releases/download/v0.7.0/capybara-linux-amd64.tar.gz"
      sha256 "28ae5b05857748061e5b26fb658f67fbfd651fb6b78fb58208e10f5d027d178c"
    end
  end

  def install
    bin.install "capybara"
  end

  test do
    assert_match "capybara v#{version} ", shell_output("#{bin}/capybara version")
    (testpath/"input/a.svg").write <<~SVG
      <svg xmlns="http://www.w3.org/2000/svg" width="60" height="40"><rect width="30" height="40" fill="red"/></svg>
    SVG
    system bin/"capybara", "convert", "--to", "auto", "--width", "90"
    system bin/"capybara", "convert", "output/a.png", "--to", "avif", "-o", "avif"
    system bin/"capybara", "convert", "avif/a.avif", "--to", "jpeg", "-o", "jpeg"
    assert_path_exists testpath/"jpeg/a.jpg"
  end
end
