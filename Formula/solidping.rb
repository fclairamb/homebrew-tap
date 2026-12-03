class Solidping < Formula
  desc "Self-hostable uptime monitoring: 40 check types, multi-region, status pages"
  homepage "https://solidping.io"
  version "0.62.0"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/fclairamb/solidping/releases/download/v0.62.0/solidping-darwin-arm64.gz"
      sha256 "605436eacc2d00bf099b9ee0976ebdcad188f063cf6c507f4a699b0616eb855c"
    end
    on_intel do
      url "https://github.com/fclairamb/solidping/releases/download/v0.62.0/solidping-darwin-amd64.gz"
      sha256 "ec8e0141d6ab3467aa3bf7d184365d261a13447885e1d6c3ec61403f3e6ebb7a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fclairamb/solidping/releases/download/v0.62.0/solidping-linux-arm64.gz"
      sha256 "738138441482e5bb5397a0f7a9fb35a1dabf8b6f1adfa5cb599c788e17b54205"
    end
    on_intel do
      url "https://github.com/fclairamb/solidping/releases/download/v0.62.0/solidping-linux-amd64.gz"
      sha256 "a1bb25deb96f32cdd07f5b303865ab8aed536b8fa757a7c4a364589b2a69d7de"
    end
  end

  def install
    bin.install Dir["solidping-*"].first => "solidping"
  end

  # config.yml and the SQLite database live in the working directory.
  service do
    run [opt_bin/"solidping", "serve"]
    working_dir var/"solidping"
    keep_alive crashed: true
    log_path var/"log/solidping.log"
    error_log_path var/"log/solidping.log"
  end

  test do
    assert_match "SolidPing monitoring service", shell_output("#{bin}/solidping --help")
  end
end
