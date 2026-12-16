class Sotto < Formula
  desc "Manage local identities and run commands with project secrets"
  homepage "https://github.com/getsotto/sotto"
  license "Apache-2.0"
  depends_on macos: :sequoia

  if Hardware::CPU.arm?
    url "https://github.com/getsotto/sotto/releases/download/v0.14.0/sotto-v0.14.0-aarch64-apple-darwin.tar.gz"
    sha256 "e358c32eecb99ad89cf0c8642d505c6d93dc6df2d35354121a10aec2a2ef99a7"
  else
    url "https://github.com/getsotto/sotto/releases/download/v0.14.0/sotto-v0.14.0-x86_64-apple-darwin.tar.gz"
    sha256 "10359624c383093927791b32b81cc6cb8de026172d75ce681afac04f0c2170fd"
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
