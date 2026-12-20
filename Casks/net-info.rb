cask "net-info" do
  version "1.3.2"
  sha256 "e7dc6a0411dca582e367c0c08181172d555efbe29186f6cccb03b1728bf9b511"

  url "https://github.com/Alaz-Oz/Net-Info/releases/download/v#{version}/Net.Info.zip"
  name "Net Info"
  desc "Shows network speed in the macOS menu bar"
  homepage "https://github.com/Alaz-Oz/Net-Info"

  livecheck do
    url "https://github.com/Alaz-Oz/Net-Info/releases/latest"
    strategy :github_latest
  end
  
  app "Net Info.app"

  depends_on macos: ">= :ventura"
  
  # Check that each path belongs to the app.
  # Documentation: https://docs.brew.sh/Cask-Cookbook#zap-creation
  zap trash: [
         "~/Desktop/Net Info.app",
         "~/Library/Application Scripts/oz.alaz.Net-Info",
         "~/Library/Containers/oz.alaz.Net-Info",
         "~/Library/Preferences/oz.alaz.Net-Info.plist",
       ]
end
