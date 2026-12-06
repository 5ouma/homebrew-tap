class Mli < Formula
  desc "Manage macOS Login Items"
  homepage "https://github.com/5ouma/mli"
  url "https://github.com/5ouma/mli/archive/refs/tags/v0.6.0.tar.gz"
  sha256 "55d2fc936f10f958cbff8197ae3cdc930a9b0cde9522b7577c7c3dd86929709b"
  license "MIT"
  head "https://github.com/5ouma/mli.git", branch: "main"

  depends_on "go" => :build
  depends_on :macos

  def install
    system "go", "build", *std_go_args
    generate_completions_from_executable("#{bin}/#{name}", "completion")
  end

  test do
    input = testpath/"login_items.json"
    input.write "[]"
    system "#{bin}/#{name}", "load", "--file", input
  end
end
