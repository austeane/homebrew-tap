class BloodMarrow < Formula
  desc "Search your past coding-agent sessions, made for agents to use"
  homepage "https://github.com/austeane/blood-marrow"
  version "0.1.4"
  license "MIT"

  bottle do
    root_url "https://github.com/austeane/blood-marrow/releases/download/v0.1.4"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "04d7446a46a7553588d743dcaf917070b08df4eead5efc26c1deaf54b56ccf41"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "2484ac7c01db62f49f7617cee9319ced35d2817506010af5a8f27da5aef8e0cd"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "5a76683304ee91b728ce2ae4ce2ea0e2caeb459eca6879a4385331a72dd83495"
  end

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sequoia
    on_arm do
      url "https://github.com/austeane/blood-marrow/releases/download/v0.1.4/marrow-0.1.4-macos-arm64.tar.gz"
      sha256 "36f021d4111fc4baadd1e11db6091f673e007f8e373ef1be602a9712d34d323b"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/austeane/blood-marrow/releases/download/v0.1.4/marrow-0.1.4-linux-x86_64.tar.gz"
      sha256 "b3f25e45c40622ddf9b1709406720500d35d4a46357efef30d1727eaba912feb"
    end
    on_arm do
      url "https://github.com/austeane/blood-marrow/releases/download/v0.1.4/marrow-0.1.4-linux-arm64.tar.gz"
      sha256 "65e6f5de3457094a50f398f8694b0b018158053cca0ef05ffea4c42d099360be"
    end
  end

  def install
    bin.install "marrow"
  end

  def caveats
    <<~TEXT
      To teach your agents to use it, and again after each update:
        marrow setup
    TEXT
  end

  test do
    assert_equal "marrow #{version}", shell_output("#{bin}/marrow --version").strip
    folder = testpath/".claude/projects/demo"
    folder.mkpath
    (folder/"a.jsonl").write <<~JSON
      {"type":"user","sessionId":"demo-session","cwd":"/demo","timestamp":"2026-01-01T00:00:00Z","message":{"role":"user","content":"the webhook retries too fast"}}
    JSON
    assert_match "retries too fast", shell_output("#{bin}/marrow webhook retries")
  end
end
