class Shellmate < Formula
  desc "Your AI shell companion - natural language to shell commands"
  homepage "https://github.com/maxbbrown03/shellmate"
  url "https://github.com/maxbbrown03/shellmate/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "SHA256_PLACEHOLDER"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *Language::Node.std_npm_install_args(libexec)
    bin.install_symlink Dir["#{libexec}/bin/*"]
  end

  test do
    # Test that the CLI can be invoked
    assert_match "Your AI shell companion", shell_output("#{bin}/shellmate --help")
  end
end
