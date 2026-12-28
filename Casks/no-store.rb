cask "no-store" do
  # adlerjohn/no-store source revision d1eadc73c2039512f881bf4fe16d504f4a925b988d531286123870e7cf3c5213
  version "0.3.0"
  sha256 "b1f1683ceb99c3132e6d32dc0fb560910e6615f64b35e8942a6485428b4170d6"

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
