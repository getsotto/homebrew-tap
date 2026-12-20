class Sotto < Formula
  desc "Manage local identities and run commands with project secrets"
  homepage "https://github.com/getsotto/sotto"
  license "Apache-2.0"
  depends_on macos: :sequoia

  if Hardware::CPU.arm?
    url "https://github.com/getsotto/sotto/releases/download/v0.15.0/sotto-v0.15.0-aarch64-apple-darwin.tar.gz"
    sha256 "169eaf43d9811564beaa264de7a17a74c0b9402d1455e59b6f14a0fd59fc8ded"
  else
    url "https://github.com/getsotto/sotto/releases/download/v0.15.0/sotto-v0.15.0-x86_64-apple-darwin.tar.gz"
    sha256 "67315681c533c0cbc0bbd09d9ecdbe2047fcac1fef0643a45b8c328f0e2ef881"
  end

  def install
    target = Hardware::CPU.arm? ? "aarch64-apple-darwin" : "x86_64-apple-darwin"
    stage = "sotto-v#{version}-#{target}"
    root = Pathname(stage).directory? ? Pathname(stage) : Pathname(".")

    bin.install root/"sotto"
    bash_completion.install root/"completions/sotto.bash" => "sotto"
    zsh_completion.install root/"completions/sotto.zsh" => "_sotto"
    fish_completion.install root/"completions/sotto.fish"
    doc.install root/"LICENSE", root/"SECURITY.md", root/"THREAT-MODEL.md"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sotto --version")
    assert_match "Usage:", shell_output("#{bin}/sotto --help")
  end
end
