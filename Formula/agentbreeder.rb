class Agentbreeder < Formula
  include Language::Python::Virtualenv

  desc "Deploy any AI agent to any cloud with one YAML file"
  homepage "https://github.com/open-agent-garden/agentbreeder"
  url "https://files.pythonhosted.org/packages/source/a/agentbreeder/agentbreeder-0.1.0.tar.gz"
  sha256 "6d59b0dad0306123552625beb79f6711cfc0a3362844e4d2aa2df4a8e1780737"
  license "Apache-2.0"
  head "https://github.com/open-agent-garden/agentbreeder.git", branch: "main"

  depends_on "python@3.12"

  resource "agentbreeder-sdk" do
    url "https://files.pythonhosted.org/packages/source/a/agentbreeder-sdk/agentbreeder_sdk-0.1.0.tar.gz"
    sha256 "ddec3330e68c62e16e54df44caa66551c01a2ad448861ead7365bfe5fce907d3"
  end

  def install
    virtualenv_install_with_resources
  end

  test do
    assert_match "AgentBreeder", shell_output("#{bin}/agentbreeder --help")
    assert_match version.to_s, shell_output("#{bin}/agentbreeder --version 2>&1", 0)
  end
end
