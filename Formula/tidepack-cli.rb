class TidepackCli < Formula
  desc "Tidepack: snapshot, undo and hand off a coding agent's workspace"
  homepage "https://github.com/prawesh-12/tidepack#readme"
  version "0.3.2"
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/prawesh-12/tidepack/releases/download/v0.3.2/tidepack-cli-aarch64-apple-darwin.tar.xz"
    sha256 "24412d9e313d7d4a4d3f8342063b0ca317d48822b99a1a5c98985ab6762d162e"
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/prawesh-12/tidepack/releases/download/v0.3.2/tidepack-cli-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "17b1e19cd46f10912c699440ded64532e681bc8878626dfbe487447f43f546c8"
    end
    if Hardware::CPU.intel?
      url "https://github.com/prawesh-12/tidepack/releases/download/v0.3.2/tidepack-cli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "a9895ddef8573ae45b458ec4574fad9341bd3610264a9b3033d425174f6f6712"
    end
  end
  license any_of: ["MIT", "Apache-2.0"]

  BINARY_ALIASES = {
    "aarch64-apple-darwin":      {},
    "aarch64-unknown-linux-gnu": {},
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
      bin.install "tidepack"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "tidepack"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "tidepack"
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
