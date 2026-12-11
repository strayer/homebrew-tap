class ClaudeCodeStatusline < Formula
  desc "Fast, dependency-free statusline and subagent panel renderer for Claude Code"
  homepage "https://github.com/strayer/claude-code-statusline"
  license "MIT"

  # Release binaries built and attested by the project's release workflow
  # (SLSA provenance; verify with `gh attestation verify`). No macOS Intel build.
  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/strayer/claude-code-statusline/releases/download/v2.0.2/claude-statusline-darwin-arm64"
      sha256 "a825ba059f48df936855bb6a680e4a1f131dfcc75d8e2c84383b6aa68d998aef"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/strayer/claude-code-statusline/releases/download/v2.0.2/claude-statusline-linux-amd64"
      sha256 "e043f137516a3d71f9301467b0eb3cf4fad741d8b5e83309762df9af5f27d8dd"
    end
    on_arm do
      url "https://github.com/strayer/claude-code-statusline/releases/download/v2.0.2/claude-statusline-linux-arm64"
      sha256 "1aa123536416dac4e11713c5179743374a067b37aa29fba56d91457e267ccb8b"
    end
  end

  def install
    binary = Dir["claude-statusline-*"].first
    bin.install binary => "claude-statusline"
    chmod 0755, bin/"claude-statusline"
  end

  test do
    input = '{"model":{"display_name":"Claude Opus 5.5"},"workspace":{"current_dir":"/tmp"},' \
            '"context_window":{"context_window_size":200000,"used_percentage":10,"remaining_percentage":90}}'
    assert_match "[Opus 5.5]", pipe_output(bin/"claude-statusline", input)

    tasks = '{"columns":120,"cwd":"/tmp","tasks":[{"id":"t1","agentType":"Explore","status":"running",' \
            '"description":"Searching","label":"Searching","model":"claude-haiku-5-5",' \
            '"contextWindowSize":200000,"tokenCount":5000,"tokenSamples":[1000,5000],"cwd":"/tmp"}]}'
    assert_match(/"id":"t1".*Haiku 5\.5/, pipe_output("#{bin}/claude-statusline --subagents", tasks))
  end
end
