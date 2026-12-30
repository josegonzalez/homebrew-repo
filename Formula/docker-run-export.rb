class DockerRunExport < Formula
  desc "Export docker run flags to various formats"
  homepage "https://github.com/dokku/docker-run-export"
  version "0.6.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dokku/docker-run-export/releases/download/v0.6.0/docker-run-export-darwin-arm64"
      sha256 "a8e0265c211bdc961c202a1f28db078b04988cad42163b2a3fa5c5c4b0c3d375"
    end

    on_intel do
      url "https://github.com/dokku/docker-run-export/releases/download/v0.6.0/docker-run-export-darwin-amd64"
      sha256 "df3e21d236d697d97407f33ada165c0552babd63c7716ea59d505b6306bc5fdf"
    end
  end

  def install
    if Hardware::CPU.arm?
      bin.install "docker-run-export-darwin-arm64" => "docker-run-export"
    else
      bin.install "docker-run-export-darwin-amd64" => "docker-run-export"
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/docker-run-export --version")
  end
end
