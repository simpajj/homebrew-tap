class Fader < Formula
  desc "Composable developer orchestration: git worktrees + Rex + Pi + OpenRouter"
  homepage "https://github.com/simpajj/fader"
  url "https://github.com/simpajj/fader/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "f12cbced6291e70e41c205e3591efa9597f023ac344bde359d0619434920a792"
  license "MIT"

  depends_on :macos
  depends_on "node"
  depends_on "tmux"

  def install
    libexec.install "bin", "src", "extensions", "completions", "package.json",
                    "LICENSE", "README.md", "docs", "assets"
    bin.write_exec_script libexec/"bin/fader"
    zsh_completion.install "completions/fader.zsh" => "_fader"
  end

  def caveats
    <<~EOS
      fader requires Pi (the coding agent runtime) to be installed separately:
        npm install -g --ignore-scripts @earendil-works/pi-coding-agent

      Configure fader and verify your installation:
        fader init
        fader doctor
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/fader --version")
  end
end
