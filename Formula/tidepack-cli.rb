class TidepackCli < Formula
  desc "Tidepack: snapshot, undo and hand off a coding agent's workspace"
  homepage "https://github.com/prawesh-12/tidepack#readme"
  version "0.1.0"
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/prawesh-12/tidepack/releases/download/v0.1.0/tidepack-cli-aarch64-apple-darwin.tar.xz"
    sha256 "864612581592e4ea78e7ae4929040be3ec761495100352f4b3aab349da9f3e4b"
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/prawesh-12/tidepack/releases/download/v0.1.0/tidepack-cli-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "83fece4c753519d56a560b9c422e65dea32de78fef37f92ffc2215783590d206"
    end
    if Hardware::CPU.intel?
      url "https://github.com/prawesh-12/tidepack/releases/download/v0.1.0/tidepack-cli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "dce53cda8c5c61ecf38b90d4264b740ea1eeb9dc11f3e809bc9450f89e88eca0"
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
