cask "showmidi" do
  version "1.0.3"
  sha256 "06057c0389ad2075558adbeab4e7921259884d7f69e2c4e5880c3516120d9fdc"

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
