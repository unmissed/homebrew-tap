class Unmissed < Formula
  desc "Unmissed from your terminal: send webhooks to your app, find and resend them, and set up sources."
  homepage "https://unmissed.dev/docs/cli"
  version "0.5.4"
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/unmissed/cli/releases/download/v0.5.4/unmissed-cli-aarch64-apple-darwin.tar.xz"
    sha256 "acc57a9f45d7c4cfa13325921a36c0380ba7c7d8054f4bfa27c3d83ed190ba2e"
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/unmissed/cli/releases/download/v0.5.4/unmissed-cli-aarch64-unknown-linux-musl.tar.xz"
      sha256 "8be2df3e95d587321ac4530667caeaa5999bbc1bff0f4783129f02b276acbd0f"
    end
    if Hardware::CPU.intel?
      url "https://github.com/unmissed/cli/releases/download/v0.5.4/unmissed-cli-x86_64-unknown-linux-musl.tar.xz"
      sha256 "f8965e5e8f65fa0fdb245ced17b00d73fd536515d3dc8bed3a9f53c459778638"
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
