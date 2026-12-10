class InfisicalWrapper < Formula
  desc "Infisical CLI wrapper with stdin/prompted secret values and better completions"
  homepage "https://github.com/EvanDurfee/infisical-wrapper"
  url "https://github.com/EvanDurfee/infisical-wrapper/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "7a22b873560f654ef09cc6f226b1ea1e7eec0461251cd3b1acb1124272773c7f"
  license "MPL-2.0"
  head "https://github.com/EvanDurfee/infisical-wrapper.git", branch: "master"

  # github_latest skips GitHub pre-releases, so only full releases are bumped to
  livecheck do
    url :stable
    strategy :github_latest
  end

  # `completion` and tab completion both run the real CLI
  depends_on "infisical"
  depends_on "jq"

  on_macos do
    # Requires bash 4.4+, util-linux (enhanced) getopt and GNU sed
    depends_on "bash"
    depends_on "gnu-getopt"
    depends_on "gnu-sed"
  end

  def install
    if OS.mac?
      libexec.install "bin/infisical-wrapper"
      path = [formula_opt_bin("bash"), formula_opt_bin("gnu-getopt"),
              formula_opt_libexec("gnu-sed")/"gnubin"].join(":")
      (bin/"infisical-wrapper").write_env_script libexec/"infisical-wrapper", PATH: "#{path}:$PATH"
    else
      bin.install "bin/infisical-wrapper"
    end

    generate_completions_from_executable(bin/"infisical-wrapper", "completion", shells: [:bash, :zsh])
  end

  test do
    ENV["INFISICAL_WRAPPER_DRY_RUN"] = "1"
    (testpath/"value").write "s3cret"
    assert_match "secrets-manager secrets create FOO=@./value",
                 shell_output("#{bin}/infisical-wrapper secrets-manager secrets create FOO --file ./value")
    assert_match "infisical-wrapper", (bash_completion/"infisical-wrapper").read
  end
end
