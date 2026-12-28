class BloodMarrow < Formula
  desc "Search your past coding-agent sessions, made for agents to use"
  homepage "https://github.com/austeane/blood-marrow"
  version "0.3.0"
  license "MIT"

  bottle do
    root_url "https://github.com/austeane/blood-marrow/releases/download/v0.3.0"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "cf5f9a0eeddf0fa4e8bfdc800d1fad1934b8c1c2017bcfb83d0eb323d9df2e06"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "483eef1bf80dbaf945e58fc945c5ff283ce207489edcec31aa831cd51a774c24"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "4718ef95e7cf64b4e8237d7be50298bd3fead3a32c9aafc5ab2754438b19507e"
  end

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sequoia
    on_arm do
      url "https://github.com/austeane/blood-marrow/releases/download/v0.3.0/marrow-0.3.0-macos-arm64.tar.gz"
      sha256 "9cbcbb2bf7db89fb9ac236fd960b5ebc137ae9026040ac8a530b33cc7085b74b"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/austeane/blood-marrow/releases/download/v0.3.0/marrow-0.3.0-linux-x86_64.tar.gz"
      sha256 "4a8d6353c51b73bc192bf49365123bb6d66a9caca8ac4f4c650e014956505b5d"
    end
    on_arm do
      url "https://github.com/austeane/blood-marrow/releases/download/v0.3.0/marrow-0.3.0-linux-arm64.tar.gz"
      sha256 "833a51d21a0d17cc20ec0c251fc369c78d904ff67245cd487444470ab6c4c82e"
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
