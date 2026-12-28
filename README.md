# Homebrew tap

Install utilities from this public tap by using their full names. Homebrew adds the tap on the first install.

| Utility | Purpose | Install |
| --- | --- | --- |
| [no-store](https://github.com/adlerjohn/no-store) | Clean up new Finder `.DS_Store` files on macOS | `brew install adlerjohn/tap/no-store` |

## no-store

Run the install command from your macOS account with the Xcode Command Line Tools installed. The cask builds the Swift program locally and starts it immediately and at login.

- Check the service with `no-store status`.
- List excluded directories with `no-store exclusions`.
- Upgrade with `brew update` followed by `brew upgrade no-store`.
- Remove the service and command with `brew uninstall no-store`. Your exclusions stay on disk.

If you installed the older `no_store` package, follow the [migration instructions](https://github.com/adlerjohn/no-store#migrating-from-no_store) before installing the renamed cask.
