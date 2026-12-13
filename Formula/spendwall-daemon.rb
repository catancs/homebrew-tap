class SpendwallDaemon < Formula
  desc "Local-first agent spend firewall"
  homepage "https://github.com/catancs/spendwall"
  version "0.1.2"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/catancs/spendwall/releases/download/v0.1.2/spendwall-daemon-aarch64-apple-darwin.tar.xz"
      sha256 "515f38dcaa104e89e882af7e58ba19995fcecd7cc02f14793406bde61a542f25"
    end
    if Hardware::CPU.intel?
      url "https://github.com/catancs/spendwall/releases/download/v0.1.2/spendwall-daemon-x86_64-apple-darwin.tar.xz"
      sha256 "7f1e867e96ac75d8c48f07883093b7d252ad4c12848d7710857ced30bb777685"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/catancs/spendwall/releases/download/v0.1.2/spendwall-daemon-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "f9c3f2a03b695394c41118bbbcec4b43dd1b2c6a6f5088c4116217f65e971aa2"
    end
    if Hardware::CPU.intel?
      url "https://github.com/catancs/spendwall/releases/download/v0.1.2/spendwall-daemon-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "1cf3b286605c6354285d20ce25523fc7d4470333c750d521656a0f706a595c93"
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
      bin.install "spendwall-daemon"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "spendwall-daemon"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "spendwall-daemon"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "spendwall-daemon"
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
