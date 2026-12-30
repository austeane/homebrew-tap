class BloodMarrow < Formula
  desc "Search your past coding-agent sessions, made for agents to use"
  homepage "https://github.com/austeane/blood-marrow"
  version "0.6.1"
  license "MIT"

  bottle do
    root_url "https://github.com/austeane/blood-marrow/releases/download/v0.6.1"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "07fce0ac67e0a52b3d1f2e5da7c1ea9d61e18ea77fb7a2e66c1654f0187c7705"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "29cd580eabe7a281b40f594494966d69d8c13b38f479391d3ccd168ab268198f"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "765161eb31e82c2b63f5aa303047b5b65049f0f97d2e29f7983436512ecb36c6"
  end

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sequoia
    on_arm do
      url "https://github.com/austeane/blood-marrow/releases/download/v0.6.1/marrow-0.6.1-macos-arm64.tar.gz"
      sha256 "ee11a4d67e4e6682d3f652bd750700d9ef678fa705ad9f399975a8beca91ad65"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/austeane/blood-marrow/releases/download/v0.6.1/marrow-0.6.1-linux-x86_64.tar.gz"
      sha256 "5da7ad2d7d7bf55dc856fb394182f2cb47eb13f378d440b9005efdb273c83d73"
    end
    on_arm do
      url "https://github.com/austeane/blood-marrow/releases/download/v0.6.1/marrow-0.6.1-linux-arm64.tar.gz"
      sha256 "ee3aae5fb21e04d68eaad54d1a7a35633f0aacc390ebdc051fbff3b38734da11"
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
