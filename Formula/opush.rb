class Opush < Formula
  desc "Send push notifications, alerts and heartbeats with Opush"
  homepage "https://opu.sh"
  url "https://registry.npmjs.org/opush-sdk/-/opush-sdk-0.1.1.tgz"
  sha256 "ae26e672a3d340a5076929f5c5a9dc8ec1a029ec94135318b747c1b3acd3da44"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/opush --version").strip
    assert_match "Usage:", shell_output("#{bin}/opush --help")
  end
end
