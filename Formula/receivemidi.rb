class Receivemidi < Formula
  desc "Multi-platform command-line tool to monitor and receive MIDI messages"
  homepage "https://github.com/gbevin/ReceiveMIDI"
  url "https://github.com/gbevin/ReceiveMIDI/archive/refs/tags/1.6.3.tar.gz"
  sha256 "767d8369ca20236e13b685edbf53abfd439674c24258665e9e55c2b5c74e9ea1"

  head "https://github.com/gbevin/ReceiveMIDI.git"

  depends_on xcode: :build

  def install
    xcodebuild "-project", "./Builds/MacOSX/receivemidi.xcodeproj", "-configuration", "Release", "SYMROOT=build", "MACOSX_DEPLOYMENT_TARGET=#{MacOS.version}"
    bin.install "./Builds/MacOSX/build/Release/receivemidi"
  end

  test do
    assert_match "Usage: receivemidi", shell_output("#{bin}/receivemidi")
  end
end
