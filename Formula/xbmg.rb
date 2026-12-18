class Xbmg < Formula
  desc "Browse, view and download Xbox screenshots and game clips in the terminal"
  homepage "https://github.com/jhnhnsn/xbmg"
  url "https://github.com/jhnhnsn/xbmg/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "467501affdc68ade2fa6e2d977974908ff5d4b80e50268bffef16b5424d43c29"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  bottle do
    root_url "https://github.com/jhnhnsn/homebrew-tap/releases/download/xbmg-0.1.0"
    rebuild 1
    sha256 cellar: :any_skip_relocation, arm64_tahoe:   "e37bac249bf3af02b498d2e0370efc838d86bb7c7e35e0b7b917e33f0ce00ae2"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "4e7328a7cace3ac8c04fe2c0823b150cf1b8468382bc3d6aa42bc976853b2f46"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "c717bae3975e36809e666fbb77b825c505e2262da96c3697bc4fab49bbc28c97"
  end

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  def caveats
    <<~EOS
      Inline video playback needs ffmpeg:
        brew install ffmpeg
    EOS
  end

  test do
    assert_match "xbmg", shell_output("#{bin}/xbmg --help")
  end
end
