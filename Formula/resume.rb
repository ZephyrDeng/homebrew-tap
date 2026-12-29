class Resume < Formula
  desc "Search local coding agent sessions and resume them in their Git worktrees"
  homepage "https://github.com/ZephyrDeng/resume"
  version "0.12.0"
  license "MIT"

  bottle do
    root_url "https://github.com/ZephyrDeng/homebrew-tap/releases/download/resume-0.12.0"
    sha256 cellar: :any_skip_relocation, arm64_monterey: "fdf51391e0637148b56d584f1c08be271bf92ef174246102c96528a2dc080030"
    sha256 cellar: :any_skip_relocation, monterey:       "125875d6ed0cfee01f9acf082c1abaaf78c1bd2eb3e68a539a5c5960b2c8be94"
    sha256 cellar: :any_skip_relocation, arm64_linux:    "bcea29ac86c1fd5eac013cf5580fbeed150842ca3fd7c52997d545a109ffed2a"
    sha256 cellar: :any_skip_relocation, x86_64_linux:   "42bc729170de3581112e525f3751e68eb0eb30a30e46b85e4bd1206507cf8503"
  end

  on_macos do
    on_arm do
      url "https://github.com/ZephyrDeng/resume/releases/download/v0.12.0/resume_Darwin_arm64.tar.gz"
      sha256 "ce65dc5ae5958786832d1cc45f165fd76640a33d7d35e4861b09b322624df167"
    end
    on_intel do
      url "https://github.com/ZephyrDeng/resume/releases/download/v0.12.0/resume_Darwin_x86_64.tar.gz"
      sha256 "82d5869335fa720d52428f23bf425caff9442de8bfde65410adc6c2d11e88f42"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ZephyrDeng/resume/releases/download/v0.12.0/resume_Linux_aarch64.tar.gz"
      sha256 "ed25a22362b1439bc8b654454b959b6478a46242285831eab545fcf41ecd7747"
    end
    on_intel do
      url "https://github.com/ZephyrDeng/resume/releases/download/v0.12.0/resume_Linux_x86_64.tar.gz"
      sha256 "a65737c4a5fcef411b4dc35e33c4c6184e337c3c1c825efae3592813ef2f75f5"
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
