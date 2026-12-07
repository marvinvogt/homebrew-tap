cask "hanko" do
  arch arm: "aarch64", intel: "x86_64"

  version "1.1.5"
  sha256 arm:   "6eff8856d3923c994a8623e82fb1e8f490f6d9e3d88a952a8015a03dd50cb973",
         intel: "428923c584a845ad965b314f91c5f43aecbdf3769ebcf69643840a126dbac400"

  url "https://github.com/marvinvogt/hanko/releases/download/v#{version}/hanko-#{version}-#{arch}-apple-darwin.tar.gz"
  name "hanko"
  desc "Keeps your allowed signers file up to date"
  homepage "https://github.com/marvinvogt/hanko"

  depends_on :macos

  binary "hanko"

  postflight_steps do
    run "/usr/bin/xattr",
        args: ["-r", "-d", "com.apple.quarantine", "{{staged_path}}/hanko"]
  end
end
