# typed: false
# frozen_string_literal: true

# easylock: from-scratch cryptography toolkit (CLI + terminal UI), EN/TR/ES.
class Easylock < Formula
  desc "File encryption, encrypted vaults and a crypto toolkit written from scratch in Rust"
  homepage "https://github.com/zlixas/easylock"
  version "0.3.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/zlixas/easylock/releases/download/v0.3.0/easylock-aarch64-apple-darwin.tar.gz"
      sha256 "f8828366503abc404b504c73600f39f56d5e0159e5ddbe2dc77034db9b74c9c6"
    end
    on_intel do
      url "https://github.com/zlixas/easylock/releases/download/v0.3.0/easylock-x86_64-apple-darwin.tar.gz"
      sha256 "d636a1ee0c68679da1ddfa5052610e1ee137610d67e344a12ea72d0259e22d1c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zlixas/easylock/releases/download/v0.3.0/easylock-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "59804acffe2b2b063b9513f224ef1f97e90caa0f6d231a63e9fcabdc051cdba3"
    end
    on_intel do
      url "https://github.com/zlixas/easylock/releases/download/v0.3.0/easylock-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "91830a93e9356ca239aa2d91b8f260adfb2d4c199864c0afd75652f8978ff605"
    end
  end

  def install
    bin.install "easylock"
  end

  test do
    assert_match "ba7816bf8f01cfea414140de5dae2223b00361a396177a9cb410ff61f20015ad",
                 pipe_output("#{bin}/easylock hash -a sha256", "abc")
  end
end
