class DevcontainerOrbstack < Formula
  desc "Run devcontainer.json environments in OrbStack Linux machines"
  homepage "https://github.com/josegonzalez/devcontainer-orbstack"
  version "0.1.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/josegonzalez/devcontainer-orbstack/releases/download/v0.1.1/devcontainer-orbstack_0.1.1_darwin_arm64.tar.gz"
      sha256 "c187749835aa0deb901a591eb86d4d32d2944844bdcb22eec25b36541236ed18"
    end

    on_intel do
      url "https://github.com/josegonzalez/devcontainer-orbstack/releases/download/v0.1.1/devcontainer-orbstack_0.1.1_darwin_amd64.tar.gz"
      sha256 "743b19cb64ec171f8cbc9493e7f9531e65c3882dd083176be3dd4ec668683c80"
    end
  end

  def install
    bin.install "devcontainer-orbstack"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/devcontainer-orbstack version")
  end
end
