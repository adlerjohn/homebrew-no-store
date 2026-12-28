cask "no-store" do
  # adlerjohn/no-store source revision 986df0e8182af4e4c83f4980d3b361df01e5f1cfd2d927115a3ad05870321ae4
  version "0.3.1"
  sha256 "f78de17d970181d32d7de237883dcf3a5aa7fd60e0ac5a404344c1854728f0d0"

  url "file://#{File.expand_path("../Source/no-store-#{version}.tar.gz", __dir__)}"
  name "no-store"
  desc "Clean up new Finder .DS_Store files using macOS file system events"
  homepage "https://github.com/adlerjohn/no-store"

  installer script: {
    executable: "no-store-#{version}/no-store",
    args:       ["cask-install"],
    sudo:       false,
  }

  binary "no-store-#{version}/no-store"

  uninstall script: {
    executable: "no-store-#{version}/no-store",
    args:       ["cask-uninstall"],
    sudo:       false,
  }
end
