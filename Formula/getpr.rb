class Getpr < Formula
  desc "Grab GitHub PR URLs from the terminal — current branch or fuzzy-pick your open PRs"
  homepage "https://github.com/xxgvqxx/getpr"
  url "https://github.com/xxgvqxx/getpr/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "f8f492507f0e3e3480e63347499d7bfe3c4bc7da0324138be83c12bd117bad64"
  license "MIT"

  depends_on "gh"
  depends_on "fzf"

  def install
    bin.install "getpr"
  end

  test do
    assert_match "GitHub PR URLs from the terminal", shell_output("#{bin}/getpr help")
  end
end
