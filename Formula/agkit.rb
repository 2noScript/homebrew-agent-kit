class Agkit < Formula
  desc "Run a shared chat across local agent CLIs"
  homepage "https://github.com/2noScript/agent-kit"
  version "0.1.0"
  license any_of: ["MIT", "Apache-2.0"]
  depends_on :macos

  on_arm do
    url "https://github.com/2noScript/agent-kit/releases/download/v0.1.0/agkit-0.1.0-aarch64-apple-darwin.tar.gz"
    sha256 "e10abf4600c5b7442069700ae19110eeef65eb71fe10d287d5bebb68029f833a"
  end

  on_intel do
    url "https://github.com/2noScript/agent-kit/releases/download/v0.1.0/agkit-0.1.0-x86_64-apple-darwin.tar.gz"
    sha256 "2cf98813b367a4e4f9551ecdc2158df47a7f07ad01a49381674f336d0cd5b185"
  end

  def install
    bin.install "agkit"
    prefix.install "LICENSE"
  end

  test do
    assert_match "agkit #{version}", shell_output("#{bin}/agkit --version")
  end
end
