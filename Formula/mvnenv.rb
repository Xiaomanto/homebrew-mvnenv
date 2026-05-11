class Mvnenv < Formula
  desc "Maven version manager inspired by jenv"
  homepage "https://github.com/Xiaomanto/maven-jenv-maven"
  url "https://github.com/Xiaomanto/maven-jenv-maven/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "f517d28e91d73c4393369268af9102377b91df5bfb3dcf77fa24da809dd81b9a"
  license "MIT"

  def install
    bin.install "bin/mvnenv"
    prefix.install "install.sh"
    prefix.install "README.md"
    prefix.install "LICENSE.txt"
  end

  test do
    output = shell_output("#{bin}/mvnenv help")
    assert_match "Usage: mvnenv <command>", output
  end
end
