class Resume < Formula
  desc "Search local coding agent sessions and resume them in their Git worktrees"
  homepage "https://github.com/ZephyrDeng/resume"
  version "0.9.1"
  license "MIT"

  bottle do
    root_url "https://github.com/ZephyrDeng/homebrew-tap/releases/download/resume-0.9.1"
    sha256 cellar: :any_skip_relocation, arm64_monterey: "07c5da03f6e491a4c4375f997def20c6fc424c90072e5e3afab506958e31ec4a"
    sha256 cellar: :any_skip_relocation, monterey:       "0c94164020a9273debd4d48f7cde0045d56b22360d91fb89aa317ca78569bff8"
    sha256 cellar: :any_skip_relocation, arm64_linux:    "f0dcedfadd8e6fd1a2846c58933561ed3c6bbaab8e6bf2a95b853140a212fefd"
    sha256 cellar: :any_skip_relocation, x86_64_linux:   "fad3063c9281d796eeaddb695237e076b75495b5110ee17d35ab59e5f49244bc"
  end

  on_macos do
    on_arm do
      url "https://github.com/ZephyrDeng/resume/releases/download/v0.9.1/resume_Darwin_arm64.tar.gz"
      sha256 "271de29a816032ca7a29121cec95eedf03068f579ecaa8d9d1d76985c1c81d26"
    end
    on_intel do
      url "https://github.com/ZephyrDeng/resume/releases/download/v0.9.1/resume_Darwin_x86_64.tar.gz"
      sha256 "30e90c457fe3267e9fa740de7e7a86b785d1556e4a1a3c898634347f7cbe65ff"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ZephyrDeng/resume/releases/download/v0.9.1/resume_Linux_aarch64.tar.gz"
      sha256 "296cda0276aaff3b3a7ce02413a92caecd19edcfe9869ec75d925b2eacc390da"
    end
    on_intel do
      url "https://github.com/ZephyrDeng/resume/releases/download/v0.9.1/resume_Linux_x86_64.tar.gz"
      sha256 "76a72a3154a9058eb1f172fbd89f9a7ac0a64ea99dc398765a00a1a0145cfd52"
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
