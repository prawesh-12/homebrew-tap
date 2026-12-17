class TidepackCli < Formula
  desc "Tidepack: snapshot, undo and hand off a coding agent's workspace"
  homepage "https://github.com/prawesh-12/tidepack#readme"
  version "0.3.3"
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/prawesh-12/tidepack/releases/download/v0.3.3/tidepack-cli-aarch64-apple-darwin.tar.xz"
    sha256 "a29494c62f7e28eb4d69c5ef7ad0d8db4997cdf9aad4642c0010c3218a06dd97"
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/prawesh-12/tidepack/releases/download/v0.3.3/tidepack-cli-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "ba844127ccbbce08600c2004070f123a4246e279a1b9c78f6fea353962cb9f79"
    end
    if Hardware::CPU.intel?
      url "https://github.com/prawesh-12/tidepack/releases/download/v0.3.3/tidepack-cli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "baa533e6bbd18be01130cc8113eb6cad6202e9aee367695995d20e74f0520723"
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
