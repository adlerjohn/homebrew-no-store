cask "no_store" do
  # adlerjohn/no_store source revision 49cb686735211ad16eeaaade24818ccbe11c638f454e59802f2e5b128892343a
  version "0.2.0"
  sha256 "2630f7752c9786204ef4f6e95dd9676391a4e4764e1ea0f4a3ac9ce11657f528"

  url "file://#{File.expand_path("../Source/no_store-#{version}.tar.gz", __dir__)}"
  name "no_store"
  desc "Clean up new Finder .DS_Store files using macOS file system events"
  homepage "https://github.com/adlerjohn/no_store"

  installer script: {
    executable: "no_store-#{version}/no_store",
    args:       ["cask-install"],
    sudo:       false,
  }

  binary "no_store-#{version}/no_store"

  uninstall script: {
    executable: "no_store-#{version}/no_store",
    args:       ["cask-uninstall"],
    sudo:       false,
  }
end
