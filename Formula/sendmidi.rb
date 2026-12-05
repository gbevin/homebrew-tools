class Sendmidi < Formula
  desc "Multi-platform command-line tool to send out MIDI messages"
  homepage "https://github.com/gbevin/SendMIDI"
  url "https://github.com/gbevin/SendMIDI/archive/refs/tags/1.4.5.tar.gz"
  sha256 "6b69643753e524d08e0d5916efc8801ecda0c103ca99abff3b71312b43e4cd58"

  head "https://github.com/gbevin/SendMIDI.git"

  depends_on xcode: :build

  def install
    xcodebuild "-project", "./Builds/MacOSX/sendmidi.xcodeproj", "-configuration", "Release", "SYMROOT=build", "MACOSX_DEPLOYMENT_TARGET=#{MacOS.version}"
    bin.install "./Builds/MacOSX/build/Release/sendmidi"
  end

  test do
    assert_match "Usage: sendmidi", shell_output("#{bin}/sendmidi")
  end
end
