class AgentBus < Formula
  desc "Claude Code leads, Codex CLI workers write the code: a tmux + git worktree coding team over MCP"
  homepage "https://github.com/dangtienhung/agent-bus"
  version "0.3.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/dangtienhung/agent-bus/releases/download/v0.3.0/agent-bus-aarch64-apple-darwin.tar.xz"
      sha256 "da4455773e871e6ad83b7dadacd1ea729a38f144d86a5b9c232e7e6f6b8f6444"
    end
    if Hardware::CPU.intel?
      url "https://github.com/dangtienhung/agent-bus/releases/download/v0.3.0/agent-bus-x86_64-apple-darwin.tar.xz"
      sha256 "6c41f5e4e5ffce56eeb3e893acb31635f1140e0c178efcb27f9f6a4eb1252adb"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/dangtienhung/agent-bus/releases/download/v0.3.0/agent-bus-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "7580c2a42facf641c4d94be20ae8c88f88e10fa22e0371fbe018c87d817d1d11"
    end
    if Hardware::CPU.intel?
      url "https://github.com/dangtienhung/agent-bus/releases/download/v0.3.0/agent-bus-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "0fc6452a7cbef4b20636b6ccaae72bfae8b875aacf07db43191dfd9327ca7317"
    end
  end
  license "MIT"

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
      bin.install "agent-bus"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "agent-bus"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "agent-bus"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "agent-bus"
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
