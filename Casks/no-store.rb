cask "no-store" do
  # adlerjohn/no-store source revision 14fd860755e4680183b77e4400894e7d547884d218d53e7d75d624b6abb2e483
  version "0.4.1"
  sha256 "0d8b50dedc8f9f72aa2da7cd8d2a6203e5bab68aa59c4e9f8c5ee4f62524dbb0"

  url "file://#{File.expand_path("../Source/no-store-#{version}.tar.gz", __dir__)}"
  name "no-store"
  desc "Clean up new Finder .DS_Store files using macOS file system events"
  homepage "https://github.com/adlerjohn/no-store"

  depends_on macos: :tahoe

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
