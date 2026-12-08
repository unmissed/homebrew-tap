class Unmissed < Formula
  desc "Unmissed from your terminal: send webhooks to your app, find and resend them, and set up sources."
  homepage "https://unmissed.dev/docs/cli"
  version "0.5.0"
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/unmissed/cli/releases/download/v0.5.0/unmissed-cli-aarch64-apple-darwin.tar.xz"
    sha256 "1a735f55d1d3a7e23bf51bfbad313850f8dd59568ee6ed695d83583f5fd41407"
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/unmissed/cli/releases/download/v0.5.0/unmissed-cli-aarch64-unknown-linux-musl.tar.xz"
      sha256 "34c05149cba7c54ac366d21e8738d36334aaf4d8d7dcbf70c560df32d864df37"
    end
    if Hardware::CPU.intel?
      url "https://github.com/unmissed/cli/releases/download/v0.5.0/unmissed-cli-x86_64-unknown-linux-musl.tar.xz"
      sha256 "4c1d7b38d879748429b53c3769a69f77e96c99dad500f1f6be07c01b21eb6f3c"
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
