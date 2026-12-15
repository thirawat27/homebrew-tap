class Qbnex < Formula
  desc "QBasic and QB64 compatible compiler and toolchain written in Rust"
  homepage "https://github.com/thirawat27/QBNex"
  license "GPL-3.0-or-later"

  livecheck do
    url :homepage
    strategy :github_latest
  end

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/thirawat27/QBNex/releases/download/v2.4.1/qbnex_v2.4.1_osx.tar.gz"
      sha256 "34c581a1192dbfca8331a335fb8df63d532c1f195baf6279b223bfa7133e2787"
    end
  end

  on_linux do
    depends_on arch: :x86_64

    on_intel do
      url "https://github.com/thirawat27/QBNex/releases/download/v2.4.1/qbnex_v2.4.1_lnx.tar.gz"
      sha256 "5b2989eee253034f9112a412e91b10572d9c6d6f60d3780ae3898a8a2b94ced0"
    end
  end

  def install
    # The compiler finds its standard library and runner next to its own executable, and
    # on macOS that path is not resolved through a symlink. So the release folder stays
    # together in libexec and bin gets small launchers that run the real files from there.
    libexec.install Dir["*"]
    %w[qb qbnex qb-fmt qb-lsp qb-dap qbit].each { |tool| bin.write_exec_script libexec/tool }
  end

  def caveats
    <<~EOS
      qbit installs QBNex packages (qbit install mlkit). They are kept in
      ~/Library/Application Support/QBNex/packages on macOS and
      ~/.local/share/qbnex/packages on Linux, outside Homebrew, so they stay
      when QBNex is upgraded or uninstalled.
    EOS
  end

  test do
    # qb builds in a target/ folder inside its own folder, which the test sandbox does not
    # let it write to in the Cellar. So the test runs a copy of the release in testpath.
    # (A normal install is user-owned and writable.)
    cp_r libexec, testpath/"qbnex"
    qb = testpath/"qbnex/qb"
    assert_match version.to_s, shell_output("#{qb} --version")
    (testpath/"hello.bas").write "PRINT \"hello\"\n"
    system qb, "hello.bas", "-o", "hello"
    assert_equal "hello", shell_output("./hello").strip
    assert_path_exists bin/"qb"
    assert_match version.to_s, shell_output("#{bin}/qbit --version")
  end
end
