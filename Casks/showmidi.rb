cask "showmidi" do
  version "1.0.2"
  sha256 "d5e17f0b7e3c1c1038d6bd0d67cf807fd7c60c20624c7dbda9062507f8dd4794"

  url "https://github.com/gbevin/ShowMIDI/releases/download/#{version}/ShowMIDI-macOS-#{version}.zip"
  name "ShowMIDI"
  desc "Multi-platform GUI application to effortlessly visualize MIDI activity"
  homepage "https://github.com/gbevin/ShowMIDI"

  depends_on macos: :monterey

  pkg "ShowMIDI-#{version}.pkg"

  uninstall pkgutil: [
    "com.uwyn.ShowMIDI",
    "com.uwyn.ShowMIDI-AU",
    "com.uwyn.ShowMIDI-CLAP-1",
    "com.uwyn.ShowMIDI-LV2-1",
    "com.uwyn.ShowMIDI-VST",
    "com.uwyn.ShowMIDI-VST3",
  ]
end
