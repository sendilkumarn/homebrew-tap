class Diffguard < Formula
  desc "Detect dangerous coding agent actions before they run"
  homepage "https://github.com/sendilkumarn/diffguard"
  version "0.5.0"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/sendilkumarn/diffguard/archive/refs/tags/v#{version}.tar.gz"
    sha256 "6b629d01f56f44f0280ccdcfc07012e525b232d169b5e97e152f69fac6e46569"

    depends_on "rust" => :build
  end

  on_linux do
    on_arm do
      url "https://github.com/sendilkumarn/diffguard/releases/download/v#{version}/diffguard-aarch64-unknown-linux-musl.tar.gz"
      sha256 "118614103d49457301bedd2709b19fa8bcf2c49b3f630ffe2b31fcb2580a9060"
    end
    on_intel do
      url "https://github.com/sendilkumarn/diffguard/releases/download/v#{version}/diffguard-x86_64-unknown-linux-musl.tar.gz"
      sha256 "745b5ed6e306105caec2a37fec212911fca8101ed897292779a3029d1e8d1487"
    end
  end

  def install
    if OS.mac?
      system "cargo", "install", *std_cargo_args(path: "crates/diffguard-cli")
    else
      bin.install "diffguard"
    end
  end

  test do
    assert_match "diffguard #{version}", shell_output("#{bin}/diffguard --version")
    assert_match "deletes project files recursively", shell_output("#{bin}/diffguard explain 'rm -rf ./data'")
  end
end
