class Dcat < Formula
  desc "A 3D model viewer for the terminal"
  homepage "https://github.com/Murat65536/dcat"
  version "1.8.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/Murat65536/dcat/releases/download/v1.8.0/dcat-aarch64-apple-darwin.tar.xz"
      sha256 "0a8d30d3bd0a39d18f09239a0edd1a4dc5db9f9fb03cca795b6dd3f8f5b7ce95"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Murat65536/dcat/releases/download/v1.8.0/dcat-x86_64-apple-darwin.tar.xz"
      sha256 "8120507f7fda93168f99a943e9e618f25cc0a92d04364d262c4dcdf19ee81d5c"
    end
  end
  if OS.linux? && Hardware::CPU.intel?
    url "https://github.com/Murat65536/dcat/releases/download/v1.8.0/dcat-x86_64-unknown-linux-gnu.tar.xz"
    sha256 "e4dc3d733bba3bb77497dd4fb9a18051d9650d31997c25add966d37bb47a5887"
  end
  license "Apache-2.0"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":     {},
    "x86_64-apple-darwin":      {},
    "x86_64-pc-windows-gnu":    {},
    "x86_64-unknown-linux-gnu": {},
  }.freeze

  def target_triple
    cpu = Hardware::CPU.arm? ? "aarch64" : "x86_64"
    os = OS.mac? ? "apple-darwin" : "unknown-linux-gnu"

    "#{cpu}-#{os}"
  end

  def install_binary_aliases!
    BINARY_ALIASES[target_triple.to_sym].each do |source, dests|
      dests.each do |dest|
        bin.install_symlink bin/source.to_s => dest
      end
    end
  end

  def install
    if OS.mac? && Hardware::CPU.arm?
      bin.install "dcat"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "dcat"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "dcat"
    end

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end
end
