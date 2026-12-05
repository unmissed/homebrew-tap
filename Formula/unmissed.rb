class Unmissed < Formula
  desc "Send the webhooks Unmissed receives to the app on your machine."
  homepage "https://unmissed.dev"
  version "0.1.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/unmissed/unmissed/releases/download/unmissed-cli-v0.1.0/unmissed-cli-aarch64-apple-darwin.tar.xz"
      sha256 "994d07fcd960366e7a58c4618cf0943e08bc9007cadef7dadd260b5ba45e76b7"
    end
    if Hardware::CPU.intel?
      url "https://github.com/unmissed/unmissed/releases/download/unmissed-cli-v0.1.0/unmissed-cli-x86_64-apple-darwin.tar.xz"
      sha256 "193528ea130202fa5e97cd7ff4a399e3cc5b8ba539223d21ba12208f03e42fe3"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/unmissed/unmissed/releases/download/unmissed-cli-v0.1.0/unmissed-cli-aarch64-unknown-linux-musl.tar.xz"
      sha256 "d2f7245f08a3e395766636290809e110f4b60b533786c03c8d0973b1323e6d56"
    end
    if Hardware::CPU.intel?
      url "https://github.com/unmissed/unmissed/releases/download/unmissed-cli-v0.1.0/unmissed-cli-x86_64-unknown-linux-musl.tar.xz"
      sha256 "77cdd8a8fc471680ce170a6e65e9a890440bebd1a735047cfda81696b641ce3e"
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
