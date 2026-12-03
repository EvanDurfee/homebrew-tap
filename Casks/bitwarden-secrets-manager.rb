cask "bitwarden-secrets-manager" do
  arch arm: "aarch64", intel: "x86_64"
  os linux: "linux"

  version "2.1.0"
  sha256 arm64_linux:  "18253757286e119d450133a87eb463bf8c1ce418ce24c834f4f250d60cba6f9e",
         x86_64_linux: "ba8233c3a4aee5d43e3c73bbd04d99e9bc5aba13bbbfd06d89b073abe732b860"

  url "https://github.com/bitwarden/sdk-sm/releases/download/bws-v#{version}/bws-#{arch}-unknown-#{os}-gnu-#{version}.zip"
  name "Bitwarden Secrets Manager CLI"
  desc "Command-line interface for Bitwarden Secrets Manager"
  homepage "https://bitwarden.com/help/secrets-manager-cli/"

  livecheck do
    url :url
    regex(/^bws[._-]v?(\d+(?:\.\d+)+)$/i)
    strategy :github_releases
  end

  depends_on linux: :any

  binary "bws"
  generate_completions_from_executable "bws", "completions"
end
