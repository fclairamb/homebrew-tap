class SolidpingClient < Formula
  desc "SolidPing CLI (sp): manage and monitor SolidPing instances"
  homepage "https://solidping.io"
  version "0.62.0"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/fclairamb/solidping/releases/download/v0.62.0/sp-darwin-arm64.gz"
      sha256 "f300bdc825fd8141c28a6ee5399bb75e8d8c80ce14b28135f55cc9ee8e8e7898"
    end
    on_intel do
      url "https://github.com/fclairamb/solidping/releases/download/v0.62.0/sp-darwin-amd64.gz"
      sha256 "81b129e65e26dd4051fa3f21afbde21e6e6e1d69da0c2bf8be3a0c24527bf7d1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fclairamb/solidping/releases/download/v0.62.0/sp-linux-arm64.gz"
      sha256 "2048956da3adb8cc5710f5b00492f21c34b28f2b9cd0539d5386794491a63555"
    end
    on_intel do
      url "https://github.com/fclairamb/solidping/releases/download/v0.62.0/sp-linux-amd64.gz"
      sha256 "3070ef9b1d27552fc6a5793ac23899a23ad0598b22dffbdef88a63aedfb3b329"
    end
  end

  def install
    bin.install Dir["sp-*"].first => "sp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sp --version")
  end
end
