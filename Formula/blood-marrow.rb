class BloodMarrow < Formula
  desc "Search your past coding-agent sessions, made for agents to use"
  homepage "https://github.com/austeane/blood-marrow"
  version "0.2.0"
  license "MIT"

  bottle do
    root_url "https://github.com/austeane/blood-marrow/releases/download/v0.2.0"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "96c4a2661bf9499f05f764ca6b0fdab0e9794779f6e396b32ab82d59fe185fd8"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "4edace80b50b82aecfc18ebb1ef937c11aaa2bb1c591699f11e1aebdd1b7a50f"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "988114bde6492fa9953c5bfbb97e61c951b72ef934faee39f104e5d91d71f286"
  end

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sequoia
    on_arm do
      url "https://github.com/austeane/blood-marrow/releases/download/v0.2.0/marrow-0.2.0-macos-arm64.tar.gz"
      sha256 "b78cf63c3e49bb96c85754451763af021aeadc6b5414cb451725606a9e8e36a5"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/austeane/blood-marrow/releases/download/v0.2.0/marrow-0.2.0-linux-x86_64.tar.gz"
      sha256 "73cf78c4f278ea11b750f7b011aab91a572d7d3e9e30d172cff952fc276c1aff"
    end
    on_arm do
      url "https://github.com/austeane/blood-marrow/releases/download/v0.2.0/marrow-0.2.0-linux-arm64.tar.gz"
      sha256 "b5277a7a0917c12aac7273d264056d52dfc2093e47072aa579f6c6759f0117e9"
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
