class Dootdoot < Formula
  desc "Deterministically turns text into BB-8-style droid sound."
  homepage "https://github.com/skeswa/dootdoot"
  version "0.2.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/skeswa/dootdoot/releases/download/v0.2.0/dootdoot-aarch64-apple-darwin.tar.xz"
      sha256 "8b778304904523f0d987435c4eda6cb87d09a3609c2c348f5643f97e7242c9c3"
    end
    if Hardware::CPU.intel?
      url "https://github.com/skeswa/dootdoot/releases/download/v0.2.0/dootdoot-x86_64-apple-darwin.tar.xz"
      sha256 "205df0afbec5e00dc60b0b38ffe4f00f50acf9cd6e69fdbabaf268b91a28e652"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin": {},
    "x86_64-apple-darwin":  {},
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
    bin.install "dootdoot" if OS.mac? && Hardware::CPU.arm?
    bin.install "dootdoot" if OS.mac? && Hardware::CPU.intel?

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end
end
