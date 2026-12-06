class Secretstore < Formula
  desc "End-to-end encrypted secrets for your projects"
  homepage "https://secretstore.dev"
  version "2026.12.6.37"

  on_macos do
    on_arm do
      url "https://secretstore.dev/downloads/secretstore_darwin_arm64.tar.gz"
      sha256 "657fd22b0a71db5eb391b787af35ccac404f0b0198835f56fc3f89abd823e50f"
    end
    on_intel do
      url "https://secretstore.dev/downloads/secretstore_darwin_amd64.tar.gz"
      sha256 "4c4ecff8b2bdc8871c27ca322083ce0ee6b6b547a45d36d701e0aa6a3fd588dd"
    end
  end

  on_linux do
    on_arm do
      url "https://secretstore.dev/downloads/secretstore_linux_arm64.tar.gz"
      sha256 "7546b12a94050113638a34cf5067aa009bbe74703623a362bc0c9045e221c788"
    end
    on_intel do
      url "https://secretstore.dev/downloads/secretstore_linux_amd64.tar.gz"
      sha256 "9bc88edcb9814a858d7fadc5836ed7ec2a1ea31ffa3073e5f0c6b2ffaaf293d1"
    end
  end

  def install
    bin.install "secretstore"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/secretstore version")
  end
end
