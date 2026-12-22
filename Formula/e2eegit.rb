class E2eegit < Formula
  desc "End-to-end encrypted Git remotes with post-quantum keys"
  homepage "https://github.com/xlxmobile/E2EEGit"
  version "0.1.1"

  on_macos do
    on_arm do
      url "https://github.com/xlxmobile/E2EEGit/releases/download/v0.1.1/e2eegit_darwin_arm64.tar.gz"
      sha256 "9bd84f10ab8862d4d58c6c4b7353b9d46ac6acac5f5909bf1052f4301120e3fb"
    end
    on_intel do
      url "https://github.com/xlxmobile/E2EEGit/releases/download/v0.1.1/e2eegit_darwin_amd64.tar.gz"
      sha256 "9651532b7ceae3a083bba60d876304bce67416df3f74a59d4f462a8e968fb426"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/xlxmobile/E2EEGit/releases/download/v0.1.1/e2eegit_linux_arm64.tar.gz"
      sha256 "1d69ba4292fae476a5d9c9363414d124f345810c551620feb447adda1b35f66d"
    end
    on_intel do
      url "https://github.com/xlxmobile/E2EEGit/releases/download/v0.1.1/e2eegit_linux_amd64.tar.gz"
      sha256 "8ebfeb4338642142b4821d98a2102d1c1a9c3f773643e931764aa2a7ab749a14"
    end
  end

  bottle do
    root_url "https://github.com/xlxmobile/E2EEGit/releases/download/v0.1.1"
    sha256 cellar: :any_skip_relocation, arm64_ventura: "f23df81a74dc9c8e2d1c71f93de58e05c9bd181e32ad578fe818c09864f8362c"
    sha256 cellar: :any_skip_relocation, ventura: "0aae7122175cc050ef89b0609d352dfa3828879974c5029d080138252a95ccfc"
    sha256 cellar: :any_skip_relocation, arm64_linux: "a232462488133eb204593cf699d060f956ee4b44c154807ebfb6b9dbc80b12a3"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "a357eaf38ba5c93e32bde0d2441560975763677b519fdfd2b7e71b7078441a19"
  end

  def install
    bin.install "E2EEGit"
    bin.install_symlink "E2EEGit" => "git-remote-e2ee"
    bin.install_symlink "E2EEGit" => "e2eegit" if OS.linux?
  end

  test do
    ENV["E2EEGIT_PASSPHRASE"] = ""
    system bin/"E2EEGit", "keygen", "--out", testpath/"identity"
    assert_match "e2eegit-pub1:", shell_output("#{bin}/E2EEGit key show --key #{testpath}/identity")
  end
end
