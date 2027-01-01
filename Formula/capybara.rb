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
      url "https://github.com/sincerefly/capybara/releases/download/v0.10.0/capybara-darwin-arm64.tar.gz"
      sha256 "2395752b4418aea73f235fae5fed6599c39367dda4b9e71da2634894afb6b433"
    end
    on_intel do
      url "https://github.com/sincerefly/capybara/releases/download/v0.10.0/capybara-darwin-amd64.tar.gz"
      sha256 "bb4c961cad95a5ed630979658b250acce4d58942d5f951ba8798fff21da0d309"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sincerefly/capybara/releases/download/v0.10.0/capybara-linux-arm64.tar.gz"
      sha256 "11930aee9c46e3295dc9767893f95dbcc78ffdbf0ca92f20c8befcd897f29553"
    end
    on_intel do
      url "https://github.com/sincerefly/capybara/releases/download/v0.10.0/capybara-linux-amd64.tar.gz"
      sha256 "ac8a0ce4202f5a6b86250244f0472c48c863a606eab13d62d061d2a9e2e4898c"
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
