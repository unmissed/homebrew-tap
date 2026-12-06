class Unmissed < Formula
  desc "Unmissed from your terminal: send webhooks to your app, find and resend them, and set up sources."
  homepage "https://unmissed.dev"
  version "0.2.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/unmissed/unmissed/releases/download/unmissed-cli-v0.2.0/unmissed-cli-aarch64-apple-darwin.tar.xz"
      sha256 "bd81323ee082f7ca46c86df482ab3d1daf0bdc490990f25b80d376b0f6684feb"
    end
    if Hardware::CPU.intel?
      url "https://github.com/unmissed/unmissed/releases/download/unmissed-cli-v0.2.0/unmissed-cli-x86_64-apple-darwin.tar.xz"
      sha256 "780c216c186cd98c96b64e54397e778af7cabccd9fdd9f1979bddf1a255ce263"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/unmissed/unmissed/releases/download/unmissed-cli-v0.2.0/unmissed-cli-aarch64-unknown-linux-musl.tar.xz"
      sha256 "d0c83e77ff48dd5e714befb1deaec13feaec40fccef00c7a332c808225549dac"
    end
    if Hardware::CPU.intel?
      url "https://github.com/unmissed/unmissed/releases/download/unmissed-cli-v0.2.0/unmissed-cli-x86_64-unknown-linux-musl.tar.xz"
      sha256 "e985ca1ac25e03d1cdf4094f35ef0543b04f496cd44289e0ff8e3f9630dffa5e"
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
