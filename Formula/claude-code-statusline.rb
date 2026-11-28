class ClaudeCodeStatusline < Formula
  desc "Fast, dependency-free statusline and subagent panel renderer for Claude Code"
  homepage "https://github.com/strayer/claude-code-statusline"
  license "MIT"

  # Release binaries built and attested by the project's release workflow
  # (SLSA provenance; verify with `gh attestation verify`). No macOS Intel build.
  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/strayer/claude-code-statusline/releases/download/v2.0.1/claude-statusline-darwin-arm64"
      sha256 "afa3c32427ab84064e2c95f3b086cf683f6f8f3a00f5a738f8a39fa95b327df1"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/strayer/claude-code-statusline/releases/download/v2.0.1/claude-statusline-linux-amd64"
      sha256 "3d8b43a8cddcbffc8025959b92e63fb3273b5757f8d625a0250d42118748e71f"
    end
    on_arm do
      url "https://github.com/strayer/claude-code-statusline/releases/download/v2.0.1/claude-statusline-linux-arm64"
      sha256 "78858fce5f170b977faa1f676612d4b83c4a04beca79494810f04530c505bac1"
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
