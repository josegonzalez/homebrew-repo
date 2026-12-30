class Safeclaw < Formula
  desc "Run Claude Code sessions in isolated Docker containers with a web dashboard"
  homepage "https://github.com/josegonzalez/safeclaw"
  version "0.8.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/josegonzalez/safeclaw/releases/download/v0.8.2/safeclaw_0.8.2_darwin_arm64.tar.gz"
      sha256 "53665df9afe6671e77214cd5a1bfea00d7cdf8e693ba1c0d69c0d8d3bf659773"
    end

    on_intel do
      url "https://github.com/josegonzalez/safeclaw/releases/download/v0.8.2/safeclaw_0.8.2_darwin_amd64.tar.gz"
      sha256 "96c95186788a05d91dacdc48e77ea8c0099dde031a60b2acead2650c4ce07d2b"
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
