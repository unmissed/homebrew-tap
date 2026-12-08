class Unmissed < Formula
  desc "Unmissed from your terminal: send webhooks to your app, find and resend them, and set up sources."
  homepage "https://unmissed.dev/docs/cli"
  version "0.5.2"
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/unmissed/cli/releases/download/v0.5.2/unmissed-cli-aarch64-apple-darwin.tar.xz"
    sha256 "498aa3c3c67f2c28f6546eed42c71060200c19db0a60d2dfa83eb0b4e2e3b27e"
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/unmissed/cli/releases/download/v0.5.2/unmissed-cli-aarch64-unknown-linux-musl.tar.xz"
      sha256 "2331dc24677082e5899dc00b1681568ac8682c63691e338cd5e7bcbb1a016ab2"
    end
    if Hardware::CPU.intel?
      url "https://github.com/unmissed/cli/releases/download/v0.5.2/unmissed-cli-x86_64-unknown-linux-musl.tar.xz"
      sha256 "5d1846cc2d4a83d52ddfd3ad0b9aa9ab375051bdc0cb22e771c1f6f874b3dead"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":               {},
    "aarch64-unknown-linux-gnu":          {},
    "aarch64-unknown-linux-musl-dynamic": {},
    "aarch64-unknown-linux-musl-static":  {},
    "x86_64-unknown-linux-gnu":           {},
    "x86_64-unknown-linux-musl-dynamic":  {},
    "x86_64-unknown-linux-musl-static":   {},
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
      bin.install "unmissed"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "unmissed"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "unmissed"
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
