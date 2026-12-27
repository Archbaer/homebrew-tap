class Dodeploy < Formula
  desc "Turn a docker-compose.yaml into deployable Terraform for AWS, GCP and Azure"
  homepage "https://github.com/Archbaer/DoDeploy"
  version "0.6.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Archbaer/DoDeploy/releases/download/v0.6.0/dodeploy-v0.6.0-aarch64-apple-darwin.tar.gz"
      sha256 "cb1bbfb26465c965acd376bebf4ba58f8a2dcc12f26ff9cb75b7231b8f5900ac"
    end

    on_intel do
      url "https://github.com/Archbaer/DoDeploy/releases/download/v0.6.0/dodeploy-v0.6.0-x86_64-apple-darwin.tar.gz"
      sha256 "772a3eefa35a097da61afc1198759f56d084ff3e27d7d64e750dfb44b49405c1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Archbaer/DoDeploy/releases/download/v0.6.0/dodeploy-v0.6.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "e801085c133032aee3530efcff9a2db02d1a3a63e502e70bdf2ce749e21a841f"
    end

    on_intel do
      url "https://github.com/Archbaer/DoDeploy/releases/download/v0.6.0/dodeploy-v0.6.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "33c7920543aa372d5287d06cfb536b57f7d8c5a877a1d2417144bb5ab34abe65"
    end
  end

  def install
    bin.install "dodeploy"
  end

  test do
    system "#{bin}/dodeploy", "--version"
  end
end
