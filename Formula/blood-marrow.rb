class BloodMarrow < Formula
  desc "Search your past coding-agent sessions, made for agents to use"
  homepage "https://github.com/austeane/blood-marrow"
  version "0.5.0"
  license "MIT"

  bottle do
    root_url "https://github.com/austeane/blood-marrow/releases/download/v0.5.0"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "1571d72c240c3f940b87eb7d713caf79d88f84d42fc1eb163c09d5abdf710ff1"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "aa7b2e4cf2588e63ecbd98ad1156c1477655ba00a8586df17b48209a08960273"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "a699ba94f09b66b194e46ec2c453dbf82611f7a89ef61250a21e48fee2aba5ae"
  end

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sequoia
    on_arm do
      url "https://github.com/austeane/blood-marrow/releases/download/v0.5.0/marrow-0.5.0-macos-arm64.tar.gz"
      sha256 "7d4d3ed80cf33063abf973edd47f46616f079e4b39095144d6b8eb89ce548bf8"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/austeane/blood-marrow/releases/download/v0.5.0/marrow-0.5.0-linux-x86_64.tar.gz"
      sha256 "42d9be4cc4d19ddec166e742793fea87d2da30a68c44970c46a50dfbe301b850"
    end
    on_arm do
      url "https://github.com/austeane/blood-marrow/releases/download/v0.5.0/marrow-0.5.0-linux-arm64.tar.gz"
      sha256 "ffd73d5485b26ebe28279f77f1065a78bb21bdb6c0a1aaaf0fa48f9dda5b4dd6"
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
