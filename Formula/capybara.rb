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
      url "https://github.com/sincerefly/capybara/releases/download/v0.9.1/capybara-darwin-arm64.tar.gz"
      sha256 "ff13db2d057bcec2cff3f72068f39415a4b325858a7adb494329e395ab84ac20"
    end
    on_intel do
      url "https://github.com/sincerefly/capybara/releases/download/v0.9.1/capybara-darwin-amd64.tar.gz"
      sha256 "db6274ba068e4fe548d38a94dea96e96d06169fdf20610cfbf6d0fb8c85618ff"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sincerefly/capybara/releases/download/v0.9.1/capybara-linux-arm64.tar.gz"
      sha256 "88f61dfd97d715924d40efa89e559648b12b6c9cfe8e94d1a8f54d11a3f1869c"
    end
    on_intel do
      url "https://github.com/sincerefly/capybara/releases/download/v0.9.1/capybara-linux-amd64.tar.gz"
      sha256 "e96dbbb1ef26c99a716d44cee1b6b52317ee6b384d544a8821b7c6638716a74f"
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
