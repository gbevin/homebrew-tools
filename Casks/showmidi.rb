cask "showmidi" do
  version "1.0.4"
  sha256 "1fb26d912565cf9f5e4c12c8a46d64a6f0588d9791494e31c5b7a141284c3cc3"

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
