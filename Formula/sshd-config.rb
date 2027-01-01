class SshdConfig < Formula
  desc "CLI tool for manipulating SSH daemon configuration files"
  homepage "https://github.com/josegonzalez/sshd-config"
  version "0.11.0"
  license "BSD-3-Clause"

  on_macos do
    on_arm do
      url "https://github.com/josegonzalez/sshd-config/releases/download/v0.11.0/sshd-config_0.11.0_darwin_arm64.tgz"
      sha256 "8a4023f7d3f8fe99977af06c5f5ddd2ef7bb0d510ca4ec2bf216e84b6cb62ec0"
    end

    on_intel do
      url "https://github.com/josegonzalez/sshd-config/releases/download/v0.11.0/sshd-config_0.11.0_darwin_amd64.tgz"
      sha256 "3aed692a1e9abddf0e5d7df8cd061b05110fee9b97db43eaed78586f767c251f"
    end
  end

  def install
    if Hardware::CPU.arm?
      bin.install "sshd-config-arm64" => "sshd-config"
    else
      bin.install "sshd-config-amd64" => "sshd-config"
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sshd-config --version")
  end
end
