class Sssh < Formula
  desc "Smart SSH wrapper with retry, key rotation, algo escalation"
  homepage "https://github.com/jpcerezo/sssh"
  url "https://github.com/jpcerezo/sssh/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "b100a68815606e7c4af6021afc23e0d2ef0d66e29b48f0e0d7077e575ab8ef2f"
  license "MIT"
  head "https://github.com/jpcerezo/sssh.git", branch: "main"

  depends_on "go" => :build
  depends_on :macos

  def install
    ldflags = %W[
      -s -w
      -X main.version=#{version}
    ]
    system "go", "build", *std_go_args(ldflags:)
  end

  test do
    assert_match "sssh #{version}", shell_output("#{bin}/sssh --version 2>&1")
    assert_match "Smart SSH Wrapper", shell_output("#{bin}/sssh --help 2>&1")
  end
end
