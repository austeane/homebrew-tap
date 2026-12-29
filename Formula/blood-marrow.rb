class BloodMarrow < Formula
  desc "Search your past coding-agent sessions, made for agents to use"
  homepage "https://github.com/austeane/blood-marrow"
  version "0.6.0"
  license "MIT"

  bottle do
    root_url "https://github.com/austeane/blood-marrow/releases/download/v0.6.0"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "9bce5cc737954687362fd700d2dea6d0cbcf020bbacb67c2bf1fb4fcdf36ee4a"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "1315f832e396af7a3f8eef54d15d20915556dc25589af917d789f491593d4f51"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "73c7cae17664df356dc1692183f70978eda6154538ff1a5cbfaf653076697675"
  end

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sequoia
    on_arm do
      url "https://github.com/austeane/blood-marrow/releases/download/v0.6.0/marrow-0.6.0-macos-arm64.tar.gz"
      sha256 "9bd6cb0ad83d99c1b5f74ab8a48553a0643b8957b380bd9781344efa72b9b7ce"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/austeane/blood-marrow/releases/download/v0.6.0/marrow-0.6.0-linux-x86_64.tar.gz"
      sha256 "efb18181086add600eed36654331f4c9f19b9470b6268b92ac378d0319b3e038"
    end
    on_arm do
      url "https://github.com/austeane/blood-marrow/releases/download/v0.6.0/marrow-0.6.0-linux-arm64.tar.gz"
      sha256 "914065fd580ba79cdfcec9b1a67bb7954d32d205c180329cae98dff0ff108735"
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
