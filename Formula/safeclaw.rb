class Safeclaw < Formula
  desc "Run Claude Code sessions in isolated Docker containers with a web dashboard"
  homepage "https://github.com/josegonzalez/safeclaw"
  version "0.8.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/josegonzalez/safeclaw/releases/download/v0.8.3/safeclaw_0.8.3_darwin_arm64.tar.gz"
      sha256 "b342481580fc364d6abdb859ab019a12e3be081037d5552552112d4620e33f4f"
    end

    on_intel do
      url "https://github.com/josegonzalez/safeclaw/releases/download/v0.8.3/safeclaw_0.8.3_darwin_amd64.tar.gz"
      sha256 "c7ad7c1c48821cfc61259501361666fa425d2ce214cbb14685e23ef176468546"
    end
  end

  def install
    bin.install "safeclaw"
    bash_completion.install "completions/safeclaw.bash" => "safeclaw"
    zsh_completion.install "completions/safeclaw.zsh" => "_safeclaw"
    fish_completion.install "completions/safeclaw.fish"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/safeclaw version")
  end
end
