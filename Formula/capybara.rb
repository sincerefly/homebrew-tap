class Capybara < Formula
  desc "Add borders to photos, and compress, convert, resize, rotate and flip them"
  homepage "https://github.com/sincerefly/capybara"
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
      url "https://github.com/sincerefly/capybara/releases/download/v0.9.0/capybara-darwin-arm64.tar.gz"
      sha256 "8033430bb454c63f4082a8275c937424671fc98a4c23421c41d575534ada3771"
    end
    on_intel do
      url "https://github.com/sincerefly/capybara/releases/download/v0.9.0/capybara-darwin-amd64.tar.gz"
      sha256 "76b54e6839978cc90a393d62fe5bfd98ba9c376fa6896b9c3382b9239e494b81"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sincerefly/capybara/releases/download/v0.9.0/capybara-linux-arm64.tar.gz"
      sha256 "3b4b12abd835ec74b147aff197dce39b47fffebab78ebca3a03cb7b561cdc4b6"
    end
    on_intel do
      url "https://github.com/sincerefly/capybara/releases/download/v0.9.0/capybara-linux-amd64.tar.gz"
      sha256 "77e993b8619bf08c58ecfb54ae800764f21f6633e77df75b16fe128e1bfd7b1d"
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
