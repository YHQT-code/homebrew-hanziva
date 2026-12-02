class Fileledger < Formula
  include Language::Python::Virtualenv

  desc "Build and verify SHA-256 manifests for file deliveries"
  homepage "https://github.com/YHQT-code/hanziva-fileledger"
  url "https://github.com/YHQT-code/hanziva-fileledger/releases/download/v0.1.0/hanziva_fileledger-0.1.0-py3-none-any.whl",
      using: :nounzip
  version "0.1.0"
  sha256 "d73d5a7a73ea7895b0f3453a7cc9fbf279c813b2ec5b863d1b9cb87b9dca4642"
  license "MIT"

  depends_on "python@3.13"

  deny_network_access!

  def install
    ENV["PIP_NO_INDEX"] = "1"
    venv = virtualenv_create(libexec, "python3.13", system_site_packages: false)
    venv.pip_install_and_link buildpath/"hanziva_fileledger-#{version}-py3-none-any.whl", build_isolation: false
  end

  test do
    mkdir "delivery"
    (testpath/"delivery/report.txt").write("a")
    system bin/"fileledger", "build", "delivery", "-o", "manifest.json"

    manifest = JSON.parse((testpath/"manifest.json").read)
    assert_equal "hanziva-fileledger/v1", manifest["format"]
    assert_equal [{ "path" => "report.txt", "size" => 1,
                    "sha256" => "ca978112ca1bbdcafac231b39a23dc4da786eff8147c4e72b9807785afee48bb" }], manifest["files"]
    assert_equal "Verified 1 files.", shell_output("#{bin}/fileledger check delivery manifest.json").strip

    File.write(testpath/"delivery/report.txt", "b")
    report = JSON.parse(shell_output("#{bin}/fileledger check delivery manifest.json --json", 1))
    assert_equal({ "missing" => [], "extra" => [], "modified" => ["report.txt"] }, report)
  end
end
