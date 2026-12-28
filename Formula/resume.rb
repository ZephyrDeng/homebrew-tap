class Resume < Formula
  desc "Search local coding agent sessions and resume them in their Git worktrees"
  homepage "https://github.com/ZephyrDeng/resume"
  version "0.11.0"
  license "MIT"

  bottle do
    root_url "https://github.com/ZephyrDeng/homebrew-tap/releases/download/resume-0.11.0"
    sha256 cellar: :any_skip_relocation, arm64_monterey: "001f31bc51615586cf3ad417573ffee0ff79902acee96731521fb30d37331922"
    sha256 cellar: :any_skip_relocation, monterey:       "cefcca0b8ddefcef25010bde7c3ed5918d14b56988c68edb71235898833b3e10"
    sha256 cellar: :any_skip_relocation, arm64_linux:    "d9441b4fc69497ddc98ffbc8b38c6c648c14b597ed3cd56114f4e1ce6a86648e"
    sha256 cellar: :any_skip_relocation, x86_64_linux:   "7fb57731cd3ca1bd0788371af1ad79bc6fd19b3c16738029d57c34f004ad7e89"
  end

  on_macos do
    on_arm do
      url "https://github.com/ZephyrDeng/resume/releases/download/v0.11.0/resume_Darwin_arm64.tar.gz"
      sha256 "3ac811221e45a1b40cd75d2352adddef3301d86e74c300f79db6a4e2e663a8e6"
    end
    on_intel do
      url "https://github.com/ZephyrDeng/resume/releases/download/v0.11.0/resume_Darwin_x86_64.tar.gz"
      sha256 "42b91f3d3cd65478e7833201df6474b5d632fd804eaff94aeab0586b5cbe90e2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ZephyrDeng/resume/releases/download/v0.11.0/resume_Linux_aarch64.tar.gz"
      sha256 "3876d1ff1a91cfacd27038b1e1b9c49329c834f3c47488d212090d7be45144e5"
    end
    on_intel do
      url "https://github.com/ZephyrDeng/resume/releases/download/v0.11.0/resume_Linux_x86_64.tar.gz"
      sha256 "706158cd86ab964d71080a89ec406b6773bf9285bc698eb5dbcce7c042181ffc"
    end
  end

  def install
    bin.install "resume"
    prefix.install "THIRD_PARTY_LICENSES"
  end

  test do
    assert_match "v#{version}", shell_output("#{bin}/resume --version")
  end
end
