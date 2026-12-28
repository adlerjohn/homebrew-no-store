# no_store for Homebrew

Install on macOS with Xcode Command Line Tools and authenticated Git read access to this private tap.

```sh
brew install adlerjohn/no-store/no_store
```

Start cleanup now and at login with `brew services start no_store`. Use `no_store status` to check the service and `no_store exclusions` to see your excluded directories. If switching from a manual source installation, uninstall it before starting the Homebrew service.

These commands remove the service and program while keeping your exclusions.

```sh
brew services stop no_store
brew uninstall no_store
```

This tap includes a checksummed source archive so Homebrew can build without a second private GitHub download. The [source repository](https://github.com/adlerjohn/no_store) contains the documentation and release helper.
