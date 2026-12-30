class GenerateFormula < Formula
  desc "Generates a formula file for the given command"
  homepage "http://josediazgonzalez.com"
  url "https://raw.githubusercontent.com/josegonzalez/homebrew-repo/29f2d492239fdcf688120c67e7d975cbde690825/bin/generate-formula"
  version "0.0.3"
  sha256 "17490fd59c0ebc24e4eb41f8374228de681a857d19038e3c00e511522537a461"

  def install
    bin.install "generate-formula"
  end

  test do
    system bin/"generate-formula"
  end
end
