class BloodMarrow < Formula
  desc "Search your past coding-agent sessions, made for agents to use"
  homepage "https://github.com/austeane/blood-marrow"
  version "0.4.0"
  license "MIT"

  bottle do
    root_url "https://github.com/austeane/blood-marrow/releases/download/v0.4.0"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "0aa5e076ea14cc2296ddafd6758ccae2565c3ac07a7272c66c48eaf7dc7b0409"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "f521687bb1d0261e5d0433ca950d3161e3c2b16928d608997ffa49a0a58cf65e"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "912bbc66cdaae3b3bc8d5359283b1e820df6e36e343e5f949a4dd2a9b54b5346"
  end

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sequoia
    on_arm do
      url "https://github.com/austeane/blood-marrow/releases/download/v0.4.0/marrow-0.4.0-macos-arm64.tar.gz"
      sha256 "b48a42cb5cc323bfed2b4803f654dcea6d72318ee4ce770b0795086ce67e5de1"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/austeane/blood-marrow/releases/download/v0.4.0/marrow-0.4.0-linux-x86_64.tar.gz"
      sha256 "19adac68ac950439dbe9f8e8a5992779f0407bb032a2b78900095019c3e3253e"
    end
    on_arm do
      url "https://github.com/austeane/blood-marrow/releases/download/v0.4.0/marrow-0.4.0-linux-arm64.tar.gz"
      sha256 "71743258f6301c0884b301b21a0aa8306db590140ac45a3b36f082f523169496"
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
