class MypovonaiClaudeKit < Formula
  desc "Guard rails and disk-cheap worktrees for Claude Code"
  homepage "https://github.com/voidengineer-911/mypovonai-claude-kit"
  url "https://github.com/voidengineer-911/mypovonai-claude-kit/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "5c6d7227c285a5c5c2d6466cdd11008d006a907791388619f23010724afbc8d4"
  license "MIT"

  uses_from_macos "python"
  depends_on "jq" => :recommended

  def install
    # the whole tree lives in libexec (the tools find lib/ and hooks/ relative to themselves);
    # only `kit` is linked into the PATH
    libexec.install "bin", "lib", "hooks", "skills", "kit.conf", ".claude-plugin", "install.sh", "uninstall.sh"
    bin.write_exec_script libexec/"bin/kit"
  end

  def caveats
    <<~EOS
      Wire the hooks and skills into Claude Code (backs up settings.json first, idempotent):
        #{opt_libexec}/install.sh
      or use the plugin instead:  /plugin marketplace add voidengineer-911/mypovonai-claude-kit
      Then check it:  kit doctor
    EOS
  end

  test do
    assert_match "kit 0.2.0", shell_output("#{bin}/kit --version")
  end
end
