class Safeclaw < Formula
  desc "Run Claude Code sessions in isolated Docker containers with a web dashboard"
  homepage "https://github.com/josegonzalez/safeclaw"
  license "MIT"
  version "0.8.0"

  on_arm do
    url "https://github.com/josegonzalez/safeclaw/releases/download/v0.8.0/safeclaw_0.8.0_darwin_arm64.tar.gz"
    sha256 "329078055039ffef8d8fa1af95e5f34fbcb942bbf2a190bc58aa0a64b2e6fa84"
  end

  on_intel do
    url "https://github.com/josegonzalez/safeclaw/releases/download/v0.8.0/safeclaw_0.8.0_darwin_amd64.tar.gz"
    sha256 "7467a36b0be0efb21024a88dae69a8e91b000f7c136697bebb7f7198c388c0fc"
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
