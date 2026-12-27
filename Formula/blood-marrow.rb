class BloodMarrow < Formula
  desc "Search your past coding-agent sessions, made for agents to use"
  homepage "https://github.com/austeane/blood-marrow"
  version "0.1.5"
  license "MIT"

  bottle do
    root_url "https://github.com/austeane/blood-marrow/releases/download/v0.1.5"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "7258055ffae7fa27140f7712b9fbc94be1ac9c692a1b3480ba3ec71a7a5064bb"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "7302581cf66d88dd102eb48d7733f73a311aa726a09cf998310d8555236bce58"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "9b4d845a8ed84c2afd1f799cef4958d8ad5cc152d008dcc8ab8238b9c491c9f9"
  end

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sequoia
    on_arm do
      url "https://github.com/austeane/blood-marrow/releases/download/v0.1.5/marrow-0.1.5-macos-arm64.tar.gz"
      sha256 "c57bb2b969ec8cb67ca7cea89cb023450ddfeb67c15b5c777a7df93e028722b8"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/austeane/blood-marrow/releases/download/v0.1.5/marrow-0.1.5-linux-x86_64.tar.gz"
      sha256 "5d7b276e74f592fe8b905086092d9af1cdedff38f401428bb64455f55ddbcfd3"
    end
    on_arm do
      url "https://github.com/austeane/blood-marrow/releases/download/v0.1.5/marrow-0.1.5-linux-arm64.tar.gz"
      sha256 "708c36572d024b54f5fb3e91eb2816c9c673bc55f20e4b51673a87181057ef29"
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
