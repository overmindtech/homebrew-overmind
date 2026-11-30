class OvermindCli < Formula
  desc "CLI to interact with the Overmind API"
  homepage "https://overmind.tech/"
  url "https://github.com/overmindtech/cli/archive/refs/tags/v1.19.9.tar.gz"
  sha256 "96880e37900a8323603732cac744106f8565dd642c2e1fb25adfb52b97853c49"
  license "Apache-2.0"

  bottle do
    root_url "https://ghcr.io/v2/overmindtech/overmind"
    manifest_sha256 "930cb3ac18ab74a041a753e8219d26b9316459085798f0c638cd1b613367e2f2"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "afc097ffb616833bfff73dffeb31b0a1f210986357dce854252d35af240ed4cf"
    sha256 cellar: :any,                 x86_64_linux:  "f86778b77f8d99cb3f893ade1fed058fa77619ddb37d7cd84ab816d1c6f507ef"
  end

  depends_on "go" => :build

  def install
    # Compile the correct version into the binary
    system "go", "build", *std_go_args(ldflags: "-s -w -X github.com/overmindtech/cli/tracing.version=v#{version}", output: "overmind")

    bin.install "overmind"
  end

  test do
    system "#{bin}/overmind", "--version"
  end
end
