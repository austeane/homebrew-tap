class BloodMarrow < Formula
  desc "Search your past coding-agent sessions, made for agents to use"
  homepage "https://github.com/austeane/blood-marrow"
  version "0.1.1"
  license "MIT"

  bottle do
    root_url "https://github.com/austeane/blood-marrow/releases/download/v0.1.1"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "075af863af95b5d84032fd065dc70b4270989eb75de5e1a339b6c0f6193f1767"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "0d2f7b364e747a7f0c4018ff40ab9a66a3ba185168a432ee3f1e6ffd859ea68a"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "0bd0e5dde7f9b0ba4341f055e96024548c44f59889f591100088a65af3cbd333"
  end

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sequoia
    on_arm do
      url "https://github.com/austeane/blood-marrow/releases/download/v0.1.1/marrow-0.1.1-macos-arm64.tar.gz"
      sha256 "cc23f36f27e4a0c8a74dcd9338336104e7f029355fd6c7ba257663e29cbc2b29"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/austeane/blood-marrow/releases/download/v0.1.1/marrow-0.1.1-linux-x86_64.tar.gz"
      sha256 "d35f935cb3c69f50a23eac0f9e4754445ed83aab7962af83b4d9d304c7721a95"
    end
    on_arm do
      url "https://github.com/austeane/blood-marrow/releases/download/v0.1.1/marrow-0.1.1-linux-arm64.tar.gz"
      sha256 "92b9f0b3ff0ad21fbcd69afdd3ca6abe0efa722dff25fc28a3faa9d279ef0dc7"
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
