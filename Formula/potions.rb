class Potions < Formula
  desc "Deploy Phoenix apps to your own servers with Potions"
  homepage "https://potions.io/docs/cli"
  version "0.1.0"
  license "MIT"

  on_macos do
    # The bundled Erlang is built for macOS 15 and newer. Inside on_macos,
    # since Homebrew on Linux treats any macOS requirement as unmet.
    depends_on macos: :sequoia

    on_arm do
      url "https://github.com/potionsio/potions_cli/releases/download/v0.1.0/potions-0.1.0-macos_arm64.tar.gz"
      sha256 "1972ce427ef41c22fe5b9fe92fd49a7e43ecf738693af4bf1034b06ffb16bbb4"
    end
    on_intel do
      url "https://github.com/potionsio/potions_cli/releases/download/v0.1.0/potions-0.1.0-macos_x86_64.tar.gz"
      sha256 "ebc30c6ba08ab14919552ae3cf644dca54b07a5a42c2cd6883446d15066c5bb6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/potionsio/potions_cli/releases/download/v0.1.0/potions-0.1.0-linux_arm64.tar.gz"
      sha256 "962c018388ec39b8481a8ba4bf628a995d986069d0d09f106dfd2534f79ac21a"
    end
    on_intel do
      url "https://github.com/potionsio/potions_cli/releases/download/v0.1.0/potions-0.1.0-linux_x86_64.tar.gz"
      sha256 "a45aafe1c4e28ab2d90f12c2e1fd55b12ec11e66cc0d8e7fd2cdf9bafa40209e"
    end
  end

  def install
    # The tarball has several top-level entries (bin, erts-*, lib, releases),
    # so Homebrew stays in the extraction root.
    libexec.install Dir["*"]
    bin.write_exec_script libexec/"bin/potions"
  end

  test do
    assert_match "potions #{version}", shell_output("#{bin}/potions --version")
  end
end
