class Meteor < Formula
  desc "Highly configurable CLI tool for writing conventional commits"
  homepage "https://github.com/stefanlogue/meteor"
  url "https://github.com/stefanlogue/meteor/archive/refs/tags/v0.33.0.tar.gz"
  sha256 "b216b04a3dbc2281f77ebbec09bdf47e084de8f12e1814b70cb6221c4d74fee9"
  license "MIT"
  head "https://github.com/stefanlogue/meteor.git", branch: "main"

  depends_on "go" => :build

  def install
    ENV["CGO_ENABLED"] = "0"
    system "go", "build", *std_go_args(ldflags: "-X main.version=#{version}")
  end

  test do
    cd testpath do
      system "git", "init"
      system "git", "config", "user.email", "test@example.com"
      system "git", "config", "user.name", "Homebrew Test"

      ENV["HOME"] = (testpath/"home").to_s
      mkdir_p testpath/"home"
      (testpath/"home/.meteor.json").write <<~JSON
        {"showIntro":false,"allowCustomPrefixes":true,
         "allowCustomScopes":true,"prefixes":[{"type":"fix","description":"a fix"}]}
      JSON

      command = "script -q /dev/null -c " \
                "'#{bin}/#{name} --as-git-editor --skip-breaking-change .git/COMMIT_EDITMSG'"
      output = pipe_output(command, "fix\n\n\n\n\n\n")
      assert_match "fix", output
    end
  end
end
