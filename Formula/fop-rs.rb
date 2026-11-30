class FopRs < Formula
  desc "Rust-based filter list optimizer for AdBlockers"
  homepage "https://github.com/ryanbr/fop-rs"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ryanbr/fop-rs/releases/download/v6.3.0/fop-6.3.0-macos-arm64"
      sha256 "838d2708aceb7cbda83f2ea2f415311faf6dc9ee5a3daaef146be5da92870706"
    else
      url "https://github.com/ryanbr/fop-rs/releases/download/v6.3.0/fop-6.3.0-macos-x86_64"
      sha256 "011d141407c2cd0cf46ad419658e3c93303db19b25e187b6035a24c040e30c49"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ryanbr/fop-rs/releases/download/v6.3.0/fop-6.3.0-linux-arm64"
      sha256 "6e9ac140e4fdf75862a75531308477f93d85c3f437699da437ec9f8883c1bbe4"
    else
      url "https://github.com/ryanbr/fop-rs/releases/download/v6.3.0/fop-6.3.0-linux-x86_64"
      sha256 "9407114c42d085d17eba72fb3139121014e3270656186585fdb5597d1270a7c4"
    end
  end

  def install
    os = OS.mac? ? "macos" : "linux"
    binary_name = "fop-6.3.0-#{os}-#{Hardware::CPU.arch}"
    bin.install binary_name
    bin.install_symlink binary_name => "fop"
    bin.install_symlink "fop" => "fop-rs"
  end

  test do
    assert_path_exists bin/"fop"
    assert_predicate bin/"fop", :executable?
    output = shell_output("#{bin}/fop --help")
    assert_match "FOP - Filter Orderer and Preener", output
  end
end
