class Capybara < Formula
  desc "Add borders to photos, and compress, convert, stitch, resize and turn them"
  homepage "https://github.com/sincerefly/capybara"
  license "MIT"

  depends_on "exiftool"
  depends_on "heydeer/tap/slimdeer"
  depends_on "jpeg-turbo"
  depends_on "libheif"
  depends_on "librsvg"
  depends_on "oxipng"
  depends_on "uv"
  depends_on "webp"

  on_macos do
    on_arm do
      url "https://github.com/sincerefly/capybara/releases/download/v0.11.0/capybara-darwin-arm64.tar.gz"
      sha256 "deaffbb3016699007ef0f9ebd8ea48a8f533f0438b682e4ca4187a87f13d6f94"
    end
    on_intel do
      url "https://github.com/sincerefly/capybara/releases/download/v0.11.0/capybara-darwin-amd64.tar.gz"
      sha256 "f468442af23fd5a14f6cbd36f24ba139a6d86cc9439353c703387168668cd638"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sincerefly/capybara/releases/download/v0.11.0/capybara-linux-arm64.tar.gz"
      sha256 "105033b75d41869d9d68afe3f585561df17c630ef05f1d933459a3295cd4a3b5"
    end
    on_intel do
      url "https://github.com/sincerefly/capybara/releases/download/v0.11.0/capybara-linux-amd64.tar.gz"
      sha256 "305c11bcc603c99d001b8a2c89c6d0e8cd33b14cbe6dd22af2961ccde24b0453"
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
