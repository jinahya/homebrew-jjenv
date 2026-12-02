class Jjenv < Formula
  desc "Extra commands for jenv (Java version manager)"
  homepage "https://github.com/jinahya/jjenv"
  url "https://github.com/jinahya/jjenv/archive/refs/tags/v0.1.1.tar.gz"
  sha256 "c71c76b4ba4568db2ec37490478f979fb6ed85e4b6b19a1d7b0854ede7fb7b0c"
  license "MIT"
  head "https://github.com/jinahya/jjenv.git", branch: "main"

  depends_on "jenv"

  def install
    libexec.install "bin", "libexec"
    bin.install_symlink libexec/"bin/jjenv"
    bash_completion.install "completions/jjenv.bash" => "jjenv"
    zsh_completion.install  "completions/jjenv.zsh"  => "_jjenv"
  end

  test do
    assert_match "jjenv #{version}", shell_output("#{bin}/jjenv --version")
    shell_output("#{bin}/jjenv commands")
  end
end
