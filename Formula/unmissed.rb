class Unmissed < Formula
  desc "Unmissed from your terminal: send webhooks to your app, find and resend them, and set up sources."
  homepage "https://unmissed.dev/docs/cli"
  version "0.4.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/unmissed/cli/releases/download/v0.4.0/unmissed-cli-aarch64-apple-darwin.tar.xz"
      sha256 "29ce8b6118e311c5e524902978239fb4c63c4cc6edfa01b71bd6eb39f355ea4c"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/unmissed/cli/releases/download/v0.4.0/unmissed-cli-aarch64-unknown-linux-musl.tar.xz"
      sha256 "fb5c249f199ce60ac1f2ed096aadebf4c86cf9733351effee6a66adbbf6ff329"
    end
    if Hardware::CPU.intel?
      url "https://github.com/unmissed/cli/releases/download/v0.4.0/unmissed-cli-x86_64-unknown-linux-musl.tar.xz"
      sha256 "1cdd0931a7778d8673bbbee8171b7dc8665d990f5e962dad341435b4510fb5f7"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin": {},
    "aarch64-unknown-linux-gnu": {},
    "aarch64-unknown-linux-musl-dynamic": {},
    "aarch64-unknown-linux-musl-static": {},
    "x86_64-unknown-linux-gnu": {},
    "x86_64-unknown-linux-musl-dynamic": {},
    "x86_64-unknown-linux-musl-static": {}
  }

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
