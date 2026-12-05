class Secretstore < Formula
  desc "End-to-end encrypted secrets for your projects"
  homepage "https://secretstore.dev"
  version "2026.12.5.33"

  on_macos do
    on_arm do
      url "https://secretstore.dev/downloads/secretstore_darwin_arm64.tar.gz"
      sha256 "426b735ed65e1969e95e99881f636683bca8638a861c24bb878d8be44162cf8e"
    end
    on_intel do
      url "https://secretstore.dev/downloads/secretstore_darwin_amd64.tar.gz"
      sha256 "1438b8c3995607b9c60d50cca38b8d071c5c490cc1e4367f4722ab7ef15e0998"
    end
  end

  on_linux do
    on_arm do
      url "https://secretstore.dev/downloads/secretstore_linux_arm64.tar.gz"
      sha256 "c9917cb9026a5f45af50ca54786605987615430e895712432aa5108d295219e2"
    end
    on_intel do
      url "https://secretstore.dev/downloads/secretstore_linux_amd64.tar.gz"
      sha256 "844aeba898b99e0c9269752ff32955e16385349815de95c40fe9e69edcbeba7b"
    end
  end

  def install
    bin.install "secretstore"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/secretstore version")
  end
end
