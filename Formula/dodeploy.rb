class Dodeploy < Formula
  desc "Turn a docker-compose.yaml into deployable Terraform for AWS, GCP and Azure"
  homepage "https://github.com/Archbaer/DoDeploy"
  version "0.5.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Archbaer/DoDeploy/releases/download/v0.5.0/dodeploy-v0.5.0-aarch64-apple-darwin.tar.gz"
      sha256 "7ecf3965173a9f2cd2a9cffafe86ad9fbdccb4023d2b73b8b1b6e9a5fd62c81a"
    end

    on_intel do
      url "https://github.com/Archbaer/DoDeploy/releases/download/v0.5.0/dodeploy-v0.5.0-x86_64-apple-darwin.tar.gz"
      sha256 "21612ca97b2c30f5885588354ba981db76e416e64d75d44dd68abdab0efa5598"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Archbaer/DoDeploy/releases/download/v0.5.0/dodeploy-v0.5.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "2090c8541dddef8ee8662ce3d43dcb0b5f1804b05a291d3e5adb284250135b19"
    end

    on_intel do
      url "https://github.com/Archbaer/DoDeploy/releases/download/v0.5.0/dodeploy-v0.5.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "817cca94c202d588894011e8fa53ebd2fc0c720a13380592f1604febc4ebd87e"
    end
  end

  def install
    bin.install "dodeploy"
  end

  test do
    system "#{bin}/dodeploy", "--version"
  end
end
