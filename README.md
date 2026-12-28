# no_store for Homebrew

Use your regular macOS account with Homebrew and the Xcode Command Line Tools installed. No GitHub sign-in is required.

```sh
brew install adlerjohn/no-store/no_store
```

The cask builds the Swift program locally and starts cleanup now and at login. Check it with `no_store status` or view your directory rules with `no_store exclusions`.

```sh
brew uninstall no_store
```

Uninstall stops the service, unregisters the login item and removes the command. Your exclusion list stays in your home directory.

If switching from the old 0.1.0 formula, stop it with `brew services stop no_store` and remove it with `brew uninstall --formula no_store` before installing the cask. For an old source installation use `make uninstall` from its checkout instead.

The [source repository](https://github.com/adlerjohn/no_store) contains the documentation and release helper.
