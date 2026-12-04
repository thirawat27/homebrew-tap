class Qbnex < Formula
  desc "QBasic and QB64 compatible compiler and toolchain written in Rust"
  homepage "https://github.com/thirawat27/QBNex"
  version "2.0.0"
  license "GPL-3.0-or-later"

  on_macos do
    depends_on arch: :arm64

    url "https://github.com/thirawat27/QBNex/releases/download/v#{version}/qbnex_v#{version}_osx.tar.gz"
    sha256 "20ea430c8caffd4d615332bedfbd2d25508f2f0bb33e486d237444b7895db9d2"
  end

  on_linux do
    depends_on arch: :x86_64

    url "https://github.com/thirawat27/QBNex/releases/download/v#{version}/qbnex_v#{version}_lnx.tar.gz"
    sha256 "e7a33828b19748fa7b6f508b1814731ebae62a7a19d063d5a52c3e97b8e19641"
  end

  livecheck do
    url :homepage
    strategy :github_latest
  end

  def install
    # The compiler finds its standard library and runner next to its own executable, and
    # on macOS that path is not resolved through a symlink. So the release folder stays
    # together in libexec and bin gets small launchers that run the real files from there.
    libexec.install Dir["*"]
    %w[qb qbnex qb-fmt qb-lsp qb-dap].each { |tool| bin.write_exec_script libexec/tool }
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
    out = Utils.popen_read("timeout 20 ./hello 2>&1; echo rc=$?; ls -la hello")
    odie out
    assert_equal "hello", shell_output("./hello").strip
    assert_path_exists bin/"qb"
  end
end
