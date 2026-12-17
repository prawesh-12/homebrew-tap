class TidepackCli < Formula
  desc "Tidepack: snapshot, undo and hand off a coding agent's workspace"
  homepage "https://github.com/prawesh-12/tidepack#readme"
  version "0.3.0"
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/prawesh-12/tidepack/releases/download/v0.3.0/tidepack-cli-aarch64-apple-darwin.tar.xz"
    sha256 "500f88dbb208cc41a9964416f9a7ef2f2d7a0577f6fa7d16b9a32886d28b37d7"
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/prawesh-12/tidepack/releases/download/v0.3.0/tidepack-cli-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "e25b24a00ef7df159e923aa88aed233065a42adcc8359a7c833953c1a8a249c7"
    end
    if Hardware::CPU.intel?
      url "https://github.com/prawesh-12/tidepack/releases/download/v0.3.0/tidepack-cli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "93b452cf5a9d03e9ac242baa3523e06db955f1d5504b4a619cf88d6c063804fb"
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
