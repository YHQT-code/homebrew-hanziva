class Runreceipt < Formula
  include Language::Python::Virtualenv

  desc "Record a local command and verify its files with SHA-256 receipts"
  homepage "https://github.com/YHQT-code/hanziva-runreceipt"
  url "https://github.com/YHQT-code/hanziva-runreceipt/releases/download/v0.1.0/hanziva_runreceipt-0.1.0-py3-none-any.whl",
      using: :nounzip
  version "0.1.0"
  sha256 "aade1672905eb7cd4b3e6178e24d91583593a288e98de78ef52e77f00a9dc4ad"
  license "MIT"

  depends_on "python@3.13"

  deny_network_access!

  def install
    ENV["PIP_NO_INDEX"] = "1"
    venv = virtualenv_create(libexec, "python3.13", system_site_packages: false)
    venv.pip_install_and_link buildpath/"hanziva_runreceipt-#{version}-py3-none-any.whl", build_isolation: false
  end

  test do
    (testpath/"input.txt").write("payload\n")
    system bin/"runreceipt", "run", "--receipt", "receipt.json", "--input", "input.txt",
           "--output", "output.txt", "--", "cp", "input.txt", "output.txt"
    assert_equal "payload\n", (testpath/"output.txt").read

    assert_match "verified: receipt.json", shell_output("#{bin}/runreceipt verify --receipt receipt.json")
    File.write(testpath/"output.txt", "PAYLOAD\n")
    assert_match "output changed: output.txt", shell_output("#{bin}/runreceipt verify --receipt receipt.json", 1)
  end
end
