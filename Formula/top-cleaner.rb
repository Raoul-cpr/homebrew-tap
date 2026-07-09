class TopCleaner < Formula
  desc "See what is eating your disk and your RAM"
  homepage "https://github.com/Raoul-cpr/top-cleaner"
  url "https://github.com/Raoul-cpr/top-cleaner/archive/refs/tags/v0.1.1.tar.gz"
  sha256 "abb778545738b484307128c11904fa2642b6baee86a8d15cb471bbaca5d4e077"
  license "MIT"
  head "https://github.com/Raoul-cpr/top-cleaner.git", branch: "main"

  depends_on "go" => :build
  # Disk sizing, memory stats and the cache registry are all macOS-specific.
  depends_on :macos

  def install
    system "go", "build", *std_go_args(ldflags: "-s -w")
  end

  test do
    assert_match "top-cleaner #{version}", shell_output("#{bin}/top-cleaner version")
    # Dry run must never delete, and must exit cleanly.
    system bin/"top-cleaner", "clean", "--only", "trash"
  end
end
