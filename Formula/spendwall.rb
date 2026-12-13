class Spendwall < Formula
  desc "Local-first agent spend firewall"
  homepage "https://github.com/catancs/spendwall"
  version "0.1.2"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/catancs/spendwall/releases/download/v0.1.2/spendwall-aarch64-apple-darwin.tar.xz"
      sha256 "402d2e2b367678af4cee8d1aacf31545a90ab1c257e63802d6dd654ce48bbece"
    end
    if Hardware::CPU.intel?
      url "https://github.com/catancs/spendwall/releases/download/v0.1.2/spendwall-x86_64-apple-darwin.tar.xz"
      sha256 "ab38bbe8cf16caa4e14533abaf933f9024f3a5493af992ef675078af6f6e910c"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/catancs/spendwall/releases/download/v0.1.2/spendwall-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "c4c58e8e44bf47f36d9b28ece4c47a2f7c9fa533d9c135038d55ab5e301af6fc"
    end
    if Hardware::CPU.intel?
      url "https://github.com/catancs/spendwall/releases/download/v0.1.2/spendwall-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "a4de9e7423ec00596647865fc3ffde828c2e2d061c4291474ebc5bd2f0eaf6a2"
    end
  end
  license "Apache-2.0"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":      {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin":       {},
    "x86_64-unknown-linux-gnu":  {},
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
      bin.install "spendwall"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "spendwall"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "spendwall"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "spendwall"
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
