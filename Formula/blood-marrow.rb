class BloodMarrow < Formula
  desc "Search your past coding-agent sessions, made for agents to use"
  homepage "https://github.com/austeane/blood-marrow"
  version "0.1.2"
  license "MIT"

  bottle do
    root_url "https://github.com/austeane/blood-marrow/releases/download/v0.1.2"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "30af33c8ea5229ab6a8b137f10b7c9346b2ad796db11d921b6ae2dd9a9981911"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "a47b0f18149db65e3b7e68551a6384be0f43349512baf58a367f060029514672"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "123d8974905b117f2e386499d9a4373447d20738c0a16219b674273b738f0a76"
  end

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sequoia
    on_arm do
      url "https://github.com/austeane/blood-marrow/releases/download/v0.1.2/marrow-0.1.2-macos-arm64.tar.gz"
      sha256 "ee613c302110e948f44437493403b8953fa98b4c055bc52f7feaeaabcb5b5e6d"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/austeane/blood-marrow/releases/download/v0.1.2/marrow-0.1.2-linux-x86_64.tar.gz"
      sha256 "3ff2c31aab4315408098caaab1e7c1451b51b053d1300a76785898c1e5e27598"
    end
    on_arm do
      url "https://github.com/austeane/blood-marrow/releases/download/v0.1.2/marrow-0.1.2-linux-arm64.tar.gz"
      sha256 "61016348999d54a35406af03d99e7c4e1af1cfae43881fa0cc70cc971650db99"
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
