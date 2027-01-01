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
      url "https://github.com/sincerefly/capybara/releases/download/v0.12.0/capybara-darwin-arm64.tar.gz"
      sha256 "206a3532c52c51116348efcd0d9e956cd4537189cab2fac0272f32de5356167c"
    end
    on_intel do
      url "https://github.com/sincerefly/capybara/releases/download/v0.12.0/capybara-darwin-amd64.tar.gz"
      sha256 "bb57e0fdad7ef36196e6361192cba41b1f60437640ba6b1191e41d18fe07d628"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sincerefly/capybara/releases/download/v0.12.0/capybara-linux-arm64.tar.gz"
      sha256 "dcdd17c80f1ebf8a6c11a841de5f20eb12d231c0898149c5610c6ffd2c4ee7a7"
    end
    on_intel do
      url "https://github.com/sincerefly/capybara/releases/download/v0.12.0/capybara-linux-amd64.tar.gz"
      sha256 "9ed2b45a925bd370ef4881af49d1e4dfaef19d57b7c431c837869cff759699a1"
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
