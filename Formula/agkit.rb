class Agkit < Formula
  desc "Run a shared chat across local agent CLIs"
  homepage "https://github.com/2noScript/agent-kit"
  version "0.2.0"
  license any_of: ["MIT", "Apache-2.0"]
  depends_on :macos

  on_arm do
    url "https://github.com/2noScript/agent-kit/releases/download/v0.2.0/agkit-0.2.0-aarch64-apple-darwin.tar.gz"
    sha256 "b6aca4c5cacd915f3d9c43d0f4ee343a0af3284947c5c5002a1eb6997dd40ea5"
  end

  on_intel do
    url "https://github.com/2noScript/agent-kit/releases/download/v0.2.0/agkit-0.2.0-x86_64-apple-darwin.tar.gz"
    sha256 "1b29f29cd7caffde6d20e2a571ca48811a28b3e98bcdfeb02bd51717d5277529"
  end

  def install
    bin.install "agkit"
    prefix.install "LICENSE"
  end

  test do
    assert_match "agkit #{version}", shell_output("#{bin}/agkit --version")
  end
end
