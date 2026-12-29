class Hnl < Formula
  desc "HNL CLI"
  homepage "https://github.com/hnlsoft/homebrew-tap"
  url "https://raw.githubusercontent.com/hnlsoft/homebrew-tap/4dad98b84c7f135911003b61fd4464bba42f10e3/placeholder.tar.gz"
  sha256 "a0aff913c3d1ad1bbe346d0dc5bd0eeb04d6808d6b34cdc329faadf10230e18c"
  version "0.1.0"                            # bumped by `hnl publish --pkg @hnlsoft/cli`
  depends_on "node"

  def install
    ENV["NPM_CONFIG_USERCONFIG"] = "#{Etc.getpwuid.dir}/.npmrc"
    system "npm", "install", "--global", "--prefix=#{libexec}", "@hnlsoft/cli@#{version}"
    bin.install_symlink Dir["#{libexec}/bin/*"]
  end
end
