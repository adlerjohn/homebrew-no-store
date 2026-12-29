cask "no-store" do
  # adlerjohn/no-store source revision 77da31141be2ee290b8279fe317ab5b677436ccd9132af43f6e7f7fc55bed709
  version "0.4.0"
  sha256 "c79853f2f3f36c0bfef373ec39bc18100c470ee428cf1e369afcfe8f4d346703"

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
