class TopCleaner < Formula
  desc "See what is eating your disk and your RAM"
  homepage "https://github.com/Raoul-cpr/top-cleaner"
  url "https://github.com/Raoul-cpr/top-cleaner/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "0be4ff327ed0729af128f2864146014cd71aa089902da0ce11425ad4253d4e88"
  license "MIT"
  head "https://github.com/Raoul-cpr/top-cleaner.git", branch: "main"

  # Disk sizing, memory stats and the cache registry are all macOS-specific.
  depends_on :macos
  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args(ldflags: "-s -w")
  end

  test do
    assert_match "top-cleaner #{version}", shell_output("#{bin}/top-cleaner version")
    # Dry run must never delete, and must exit cleanly.
    system bin/"top-cleaner", "clean", "--only", "trash"
  end
end
