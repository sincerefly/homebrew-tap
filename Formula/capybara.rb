class Capybara < Formula
  desc "Add borders to photos, and compress, convert, resize and rotate them"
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
      url "https://github.com/sincerefly/capybara/releases/download/v0.8.0/capybara-darwin-arm64.tar.gz"
      sha256 "d4c02dcc3d4a3b97982c36c3dea8c1d180d4fcaa2302f8cff26622b4030a9dad"
    end
    on_intel do
      url "https://github.com/sincerefly/capybara/releases/download/v0.8.0/capybara-darwin-amd64.tar.gz"
      sha256 "263405a4662d03aebe51d304be14f453fefbd66dc3d6d5fe923207e5c05ca1b9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sincerefly/capybara/releases/download/v0.8.0/capybara-linux-arm64.tar.gz"
      sha256 "c2461a5d7d2b92bec24d7a414b013b066c661127fa0a6517f7042920acc43473"
    end
    on_intel do
      url "https://github.com/sincerefly/capybara/releases/download/v0.8.0/capybara-linux-amd64.tar.gz"
      sha256 "8265a59cf3837f47cf571373206c4cf84c053e671c10fb62143e92322039ca38"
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
