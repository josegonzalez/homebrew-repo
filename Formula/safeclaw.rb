class Safeclaw < Formula
  desc "Run Claude Code sessions in isolated Docker containers with a web dashboard"
  homepage "https://github.com/josegonzalez/safeclaw"
  license "MIT"
  version "0.8.1"

  on_arm do
    url "https://github.com/josegonzalez/safeclaw/releases/download/v0.8.1/safeclaw_0.8.1_darwin_arm64.tar.gz"
    sha256 "0f24aa92b7fc96e34a668fc1f19ef354901a82f9779393ec032bfb362b221ac2"
  end

  on_intel do
    url "https://github.com/josegonzalez/safeclaw/releases/download/v0.8.1/safeclaw_0.8.1_darwin_amd64.tar.gz"
    sha256 "0c74da99dbbdfb43b1e0ab5b89a675f89d71febb2f407d88db3e5cf10420e02e"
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
