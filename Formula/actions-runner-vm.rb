class ActionsRunnerVm < Formula
  desc "GitHub Actions runner orchestrator for VM and container backends"
  homepage "https://github.com/josegonzalez/actions-runner-vm"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/josegonzalez/actions-runner-vm/releases/download/v0.1.0/actions-runner-vm_0.1.0_darwin_arm64.tar.gz"
      sha256 "3f1cbe3454c3aaa1e1cf5f19b12fa08bab48c4f1d33c6e03b6d428c2db75f157"
    end

    on_intel do
      url "https://github.com/josegonzalez/actions-runner-vm/releases/download/v0.1.0/actions-runner-vm_0.1.0_darwin_amd64.tar.gz"
      sha256 "c69484cdcb64102493d4654b98be3d758c2b77d2ab76efcb50d4dc1959a78449"
    end
  end

  def install
    bin.install "arvm", "arvmctl"
    generate_completions_from_executable(bin/"arvm", "completion")
    generate_completions_from_executable(bin/"arvmctl", "completion")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/arvm version")
    assert_match version.to_s, shell_output("#{bin}/arvmctl version")
  end
end
