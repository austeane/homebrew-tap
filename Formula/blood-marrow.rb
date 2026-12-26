class BloodMarrow < Formula
  desc "Search your past coding-agent sessions, made for agents to use"
  homepage "https://github.com/austeane/blood-marrow"
  version "0.1.3"
  license "MIT"

  bottle do
    root_url "https://github.com/austeane/blood-marrow/releases/download/v0.1.3"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "2ad10a6dcc50d077bf471341380d79e3933519769b746302e0fa318c53165797"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "a52a2beeb112010c6889c5e6f71dba5a3efdaa8b048d9da55726c5f700f5c981"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "57748af27fa1057dce14a39b436f769e53038e4df6e5388d346cd07b132387b1"
  end

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sequoia
    on_arm do
      url "https://github.com/austeane/blood-marrow/releases/download/v0.1.3/marrow-0.1.3-macos-arm64.tar.gz"
      sha256 "1d6dab94fe7d309f08d20577f71e791b24b58626f5865801d4ea30ab174aa68c"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/austeane/blood-marrow/releases/download/v0.1.3/marrow-0.1.3-linux-x86_64.tar.gz"
      sha256 "ee04a849739897419d8173eb83c3959821d87400b2d113b1d798645a99efa1ed"
    end
    on_arm do
      url "https://github.com/austeane/blood-marrow/releases/download/v0.1.3/marrow-0.1.3-linux-arm64.tar.gz"
      sha256 "ab8795ec46384e8c11818f71942e16367a4135815c60b634b05e6d404b7f4269"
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
