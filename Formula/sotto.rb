class Sotto < Formula
  desc "Manage local identities and run commands with project secrets"
  homepage "https://github.com/getsotto/sotto"
  license "Apache-2.0"
  depends_on macos: :sequoia

  if Hardware::CPU.arm?
    url "https://github.com/getsotto/sotto/releases/download/v0.16.0/sotto-v0.16.0-aarch64-apple-darwin.tar.gz"
    sha256 "a9bbf0ac1f8269dfaed19ac11abc2a8b7aeae2bbe50a52f2ee1cd3cd63610e17"
  else
    url "https://github.com/getsotto/sotto/releases/download/v0.16.0/sotto-v0.16.0-x86_64-apple-darwin.tar.gz"
    sha256 "5d1682867c7b49c3ac7af65f66c2681c03ce962b573f84e1434a8a5dfeb5b98d"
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
