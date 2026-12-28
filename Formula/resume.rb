class Resume < Formula
  desc "Search local coding agent sessions and resume them in their Git worktrees"
  homepage "https://github.com/ZephyrDeng/resume"
  version "0.10.0"
  license "MIT"

  bottle do
    root_url "https://github.com/ZephyrDeng/homebrew-tap/releases/download/resume-0.10.0"
    sha256 cellar: :any_skip_relocation, arm64_monterey: "42563b6122b83ec4dc5371ce3856f57a2b435ec0993da0c6258c8eeeab2e8b39"
    sha256 cellar: :any_skip_relocation, monterey:       "bf0bae80fbc6534f44ccf703e2589e6890cedd062717ec020973af2b220583fc"
    sha256 cellar: :any_skip_relocation, arm64_linux:    "830645e29b91cc55ab0cae6f2a3cc376edee20f70a515f446bda4a31a675124a"
    sha256 cellar: :any_skip_relocation, x86_64_linux:   "c224f8945fffac35d7382bf2e9fd82e8fc0dc9460997adefa758b1e87e84a38e"
  end

  on_macos do
    on_arm do
      url "https://github.com/ZephyrDeng/resume/releases/download/v0.10.0/resume_Darwin_arm64.tar.gz"
      sha256 "18f32a8e9e6c3032c6c7bf8e468240e3f8a50750d11df3399dbd34c6534c484f"
    end
    on_intel do
      url "https://github.com/ZephyrDeng/resume/releases/download/v0.10.0/resume_Darwin_x86_64.tar.gz"
      sha256 "5515bd1edf87e47cb49c7bf28688a328e215c1ede4f27f0386c1ef6915781ecb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ZephyrDeng/resume/releases/download/v0.10.0/resume_Linux_aarch64.tar.gz"
      sha256 "455eed80a3fe0094fb71e920c116db5caf9c207f2c2d6689a2266472921c921b"
    end
    on_intel do
      url "https://github.com/ZephyrDeng/resume/releases/download/v0.10.0/resume_Linux_x86_64.tar.gz"
      sha256 "92856b19b070e73a3c7a5f4d691c6a7e467e4f3ed40184da20328cf33a8a568b"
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
