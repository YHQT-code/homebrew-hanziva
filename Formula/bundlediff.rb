class Bundlediff < Formula
  desc "Compare FileLedger manifests by path, size, and SHA-256"
  homepage "https://yhqt-code.github.io/hanziva-bundlediff/"
  url "https://github.com/YHQT-code/hanziva-bundlediff/archive/e67962c5ba32e32210ce9568ee0f014e1d45ea17.tar.gz"
  version "0.1.0"
  sha256 "a571be83c621f3575da83da45f0d83ba63a5efb55deb1862f7ec899e167cb9cc"
  license "MIT"
  revision 1

  depends_on "go" => :build

  deny_network_access!

  resource "x-text" do
    # golang.org/x/text v0.44.0, as required by the upstream go.mod.
    url "https://github.com/golang/text/archive/6070ac32abcdd1670599eeb3ee4d513c8184a513.tar.gz"
    sha256 "7c421c0bf6fa43e27c6b553313ed194808af302954e4f8d22a4169d36d0e5e78"
  end

  def install
    resource("x-text").stage buildpath/"x-text"
    ENV["GOPROXY"] = "off"

    cd "go" do
      system "go", "mod", "edit", "-replace=golang.org/x/text=../x-text"
      system "go", "build", *std_go_args(output: bin/"bundlediff", ldflags: "-X main.version=#{version}"),
                             "./cmd/bundlediff"
    end
    pkgshare.install buildpath/"x-text/LICENSE" => "LICENSE.golang-x-text"
  end

  test do
    manifest = { format: "hanziva-fileledger/v1", files: [{ path: "example.txt", size: 1 }] }
    manifest[:files][0][:sha256] = "ca978112ca1bbdcafac231b39a23dc4da786eff8147c4e72b9807785afee48bb"
    (testpath/"before.json").write(manifest.to_json)
    manifest[:files][0][:sha256] = "3e23e8160039594a33894f6564e1b1348bbd7a0088d42c4acb73eeaed59c009d"
    (testpath/"after.json").write(manifest.to_json)

    assert_equal version.to_s, shell_output("#{bin}/bundlediff --version").strip
    report = JSON.parse(shell_output("#{bin}/bundlediff before.json after.json", 1))
    assert_equal({ "counts" => { "added" => 0, "removed" => 0, "modified" => 1, "unchanged" => 0 } }, report)
  end
end
