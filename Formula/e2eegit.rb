class E2eegit < Formula
  desc "End-to-end encrypted Git remotes with post-quantum keys"
  homepage "https://github.com/xlxmobile/E2EEGit"
  version "0.1.0"

  on_macos do
    on_arm do
      url "https://github.com/xlxmobile/E2EEGit/releases/download/v0.1.0/e2eegit_darwin_arm64.tar.gz"
      sha256 "5b14aa6485e66357c4afb33068effe12653f933712b0d41d90d7b90b9e13b7fe"
    end
    on_intel do
      url "https://github.com/xlxmobile/E2EEGit/releases/download/v0.1.0/e2eegit_darwin_amd64.tar.gz"
      sha256 "fb11bb8293d1659724f7811b8582ed4c6eac55abd186cbad9e0025925e23410d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/xlxmobile/E2EEGit/releases/download/v0.1.0/e2eegit_linux_arm64.tar.gz"
      sha256 "3d4cb3cc227ec9edb5e6c1a373e70c782fbca4569c96ce2eb689f9a8aef2b0d8"
    end
    on_intel do
      url "https://github.com/xlxmobile/E2EEGit/releases/download/v0.1.0/e2eegit_linux_amd64.tar.gz"
      sha256 "550352254ca9704590176806e741484519ff7b5a0f1873d765c4bac83f97309e"
    end
  end

  bottle do
    root_url "https://github.com/xlxmobile/E2EEGit/releases/download/v0.1.0"
    sha256 cellar: :any_skip_relocation, arm64_ventura: "567939032922e9ade75cae911b1470b27e8dbcfb67816b4e550d3ab063d5aef8"
    sha256 cellar: :any_skip_relocation, ventura: "4d98fa4089ee25240768614aedcf004759525fc1c93a85a7ab7865c9d3822886"
    sha256 cellar: :any_skip_relocation, arm64_linux: "ebddf5dc930eef31e6a13c4cf6940905a426bda5da15fc81cf450d9d86d7ecb1"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "df00532b327259a448021b5796d2b985c423edb5e537839c831677a4286aa156"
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
