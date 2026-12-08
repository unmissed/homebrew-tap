class Unmissed < Formula
  desc "Unmissed from your terminal: send webhooks to your app, find and resend them, and set up sources."
  homepage "https://unmissed.dev/docs/cli"
  version "0.5.3"
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/unmissed/cli/releases/download/v0.5.3/unmissed-cli-aarch64-apple-darwin.tar.xz"
    sha256 "27c2df8e648370a351aae7177e3e67ba3bfb163a74a57ba97739fa6cbb1d18b8"
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/unmissed/cli/releases/download/v0.5.3/unmissed-cli-aarch64-unknown-linux-musl.tar.xz"
      sha256 "da466035de1e8eb14caae4fb8b63b14b8ee92752b89b53b44e8f657a4d53775e"
    end
    if Hardware::CPU.intel?
      url "https://github.com/unmissed/cli/releases/download/v0.5.3/unmissed-cli-x86_64-unknown-linux-musl.tar.xz"
      sha256 "a502cfb37410a36a3f5c45823a199c75e1f90b853cdcb2e88769a6fb05776f66"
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
