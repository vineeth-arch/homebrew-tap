# Homebrew tap

```sh
brew tap vineeth-arch/tap
brew trust vineeth-arch/tap   # Homebrew 7+ asks once for third-party taps
brew install --cask design-insaeit-agent
```

The app updates itself from GitHub Releases (Design Insaeit Agent > Check for Updates…). `brew upgrade --cask --greedy design-insaeit-agent` also works.
