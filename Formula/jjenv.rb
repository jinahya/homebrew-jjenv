class Jjenv < Formula
  desc "Extra commands for jenv (Java version manager)"
  homepage "https://github.com/jinahya/jjenv"
  url "https://github.com/jinahya/jjenv/archive/refs/tags/v0.1.2.tar.gz"
  sha256 "11950af4b35f3892e4568531a4249724bd92820373950dc44c6ef46e8dc0ae0a"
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
