class AgentBus < Formula
  desc "Claude Code leads, Codex CLI workers write the code: a tmux + git worktree coding team over MCP"
  homepage "https://github.com/dangtienhung/agent-bus"
  version "0.1.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/dangtienhung/agent-bus/releases/download/v0.1.0/agent-bus-aarch64-apple-darwin.tar.xz"
      sha256 "5a96a8203f024757238d5427f163a17d63352e0c81dec577d14177063df6412d"
    end
    if Hardware::CPU.intel?
      url "https://github.com/dangtienhung/agent-bus/releases/download/v0.1.0/agent-bus-x86_64-apple-darwin.tar.xz"
      sha256 "d515f782ebca8fc5e0c9c4d3ad6fac4d3a7fde0588317cfa2b64378ac1a28278"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/dangtienhung/agent-bus/releases/download/v0.1.0/agent-bus-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "744589fee7ff7881a5b2e5d04c55143e91d1a331041f7fe99aab8536dd76a617"
    end
    if Hardware::CPU.intel?
      url "https://github.com/dangtienhung/agent-bus/releases/download/v0.1.0/agent-bus-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "41841647b89f318b20a4add8393cc50b432e1b690772f3dbc6fea29c99675f58"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin": {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin": {},
    "x86_64-unknown-linux-gnu": {}
  }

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
