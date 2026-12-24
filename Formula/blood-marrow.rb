class BloodMarrow < Formula
  desc "Search your past coding-agent sessions, made for agents to use"
  homepage "https://github.com/austeane/blood-marrow"
  version "0.1.0"
  license "MIT"

  bottle do
    root_url "https://github.com/austeane/blood-marrow/releases/download/v0.1.0"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "22df19b30753a1108d43ed0e20ecca413bfef6b55d93ab17ea4dac1e3eb35d47"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "47bf96ded768448e8966a74aaabb6975e44f9fa0d95eb152a522992a2e65c11d"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "e19b30cc6470eea017b0cb4772007e2a4c3ecc5dd0a580b9e99fa8594f070d58"
  end

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sequoia
    on_arm do
      url "https://github.com/austeane/blood-marrow/releases/download/v0.1.0/marrow-0.1.0-macos-arm64.tar.gz"
      sha256 "277efc836f0fc0cffe80493992ca82fb9f0dc60b3645ce2195670022a049a9c4"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/austeane/blood-marrow/releases/download/v0.1.0/marrow-0.1.0-linux-x86_64.tar.gz"
      sha256 "c898fc672e111c9de72d83a6eb1b689ba7664b99da09b82a6798d10b160e99ad"
    end
    on_arm do
      url "https://github.com/austeane/blood-marrow/releases/download/v0.1.0/marrow-0.1.0-linux-arm64.tar.gz"
      sha256 "99a0ae8b2189a5ac2514f3c55c5d545389442b71cc9377e76eb80144f88ef8d9"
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
