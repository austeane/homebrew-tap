class BloodMarrow < Formula
  desc "Search your past coding-agent sessions, made for agents to use"
  homepage "https://github.com/austeane/blood-marrow"
  version "0.7.0"
  license "MIT"

  bottle do
    root_url "https://github.com/austeane/blood-marrow/releases/download/v0.7.0"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "408adb1cbac5b568d05572ee5f0e3c53061602a3e47088fb570198019ecb662d"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "a5f4f6a57572653af99b0240f644b555a2c2d17ec3bbc9980362d0e437f80662"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "01d2ca4310fefc138095718bf84681aeaaede27e9c60b84bc3e2150fb7c6c51c"
  end

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sequoia
    on_arm do
      url "https://github.com/austeane/blood-marrow/releases/download/v0.7.0/marrow-0.7.0-macos-arm64.tar.gz"
      sha256 "5699e89c82a2d954bfe662eda385fb7bc3905af7498a63c8b763ff06ef56e1c0"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/austeane/blood-marrow/releases/download/v0.7.0/marrow-0.7.0-linux-x86_64.tar.gz"
      sha256 "ffd4dfcf3825433a4fd737953013ff8b29da4fff2f43ea876260ccc98b702c50"
    end
    on_arm do
      url "https://github.com/austeane/blood-marrow/releases/download/v0.7.0/marrow-0.7.0-linux-arm64.tar.gz"
      sha256 "c78d73b3f0432971b727bc0072937df91d87795451db3aad17d3079178e95291"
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
