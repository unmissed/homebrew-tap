class Unmissed < Formula
  desc "Unmissed from your terminal: send webhooks to your app, find and resend them, and set up sources."
  homepage "https://unmissed.dev"
  version "0.3.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/unmissed/unmissed/releases/download/unmissed-cli-v0.3.0/unmissed-cli-aarch64-apple-darwin.tar.xz"
      sha256 "a1e424fecd24f196ca54e419b0213414e11df2508cefde289c449ad738ac976d"
    end
    if Hardware::CPU.intel?
      url "https://github.com/unmissed/unmissed/releases/download/unmissed-cli-v0.3.0/unmissed-cli-x86_64-apple-darwin.tar.xz"
      sha256 "fd90ac94b3899e71fc6f0271d87e5fd0105d43b471349ee9e03db7835b614d8b"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/unmissed/unmissed/releases/download/unmissed-cli-v0.3.0/unmissed-cli-aarch64-unknown-linux-musl.tar.xz"
      sha256 "32dd8df5e51633b5d7b833d7a0d9fcab840db12cddddd16dbbad3f2b5a1d4c18"
    end
    if Hardware::CPU.intel?
      url "https://github.com/unmissed/unmissed/releases/download/unmissed-cli-v0.3.0/unmissed-cli-x86_64-unknown-linux-musl.tar.xz"
      sha256 "1c0fe96b1f294f9100f015e38cfb2f69c300a18f4474538307e6e5968ff589fa"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":               {},
    "aarch64-unknown-linux-gnu":          {},
    "aarch64-unknown-linux-musl-dynamic": {},
    "aarch64-unknown-linux-musl-static":  {},
    "x86_64-apple-darwin":                {},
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
    if OS.mac? && Hardware::CPU.intel?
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
