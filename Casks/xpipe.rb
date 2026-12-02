cask "xpipe" do
  arch arm: "arm64", intel: "x86_64"
  version "24.14"
  desc "Your entire server infrastructure at your fingertips"
  homepage "https://xpipe.io"
  url "https://github.com/xpipe-io/xpipe/releases/download/#{version}/xpipe-installer-macos-#{arch}.pkg"
  sha256 arm: "7a239455ae42cf299ef3038949ec1afd73a0dee3e26309b31a3f1b143b50cee8", intel: "2d806baa3d7225a3bfa2903b0510d040eadef5ddb9ef53ed6306a91fe4a69dd0"
  name "XPipe"
  auto_updates true

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on formula: "util-linux"

  pkg "xpipe-installer-macos-#{arch}.pkg"
  uninstall script:  {
        executable: "/Applications/XPipe.app/Contents/Resources/scripts/uninstall.sh",
        args:       [],
        sudo:       true,
      },
      pkgutil: "io.xpipe.xpipe"
  zap trash: [
    "~/.xpipe"
  ]
end