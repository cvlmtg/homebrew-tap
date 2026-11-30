class Hume < Formula
  desc "Modal text editor for the terminal"
  homepage "https://cvlmtg.github.io/HUME/"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/cvlmtg/HUME/releases/download/v0.23.0/hume-0.23.0-b754d2731-aarch64-apple-darwin.tar.gz"
      sha256 "43164a4d13524f663f6d80d7713870ffd8f0997e89c8f5e41a4cf3f5d791b053"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/cvlmtg/HUME/releases/download/v0.23.0/hume-0.23.0-b754d2731-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "62c4c46abeac9033cf41d75af7a5b674bb76e468d58783f0d070e12f94c49474"
    end
    on_arm do
      url "https://github.com/cvlmtg/HUME/releases/download/v0.23.0/hume-0.23.0-b754d2731-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2af2a47d58121596ab9f6eac146d4bf8021c12173c1342f15fcd292feb37faf5"
    end
  end

  def install
    bin.install "bin/hume"
    pkgshare.install "share/hume/runtime"
  end

  test do
    (testpath/"in.txt").write "hello\n"
    # :tutor opens the tutor from the runtime directory, and --output writes
    # the buffer it leaves focused.
    system bin/"hume", "--no-config", "--keys", ":tutor<ret>",
           "--output", testpath/"out.txt", testpath/"in.txt"
    assert_match "HUME Tutor", (testpath/"out.txt").read
  end
end
