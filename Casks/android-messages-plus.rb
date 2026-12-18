cask "android-messages-plus" do
  version "7.3.0"
  sha256 "8b21db27989f621c830ea345cf83c134d4577c8d925395e02d5423cc1d8767cd"

  url "https://github.com/LanikSJ/android-messages-desktop/releases/download/#{version}/Android-Messages-v#{version}-mac-universal.zip"
  name "Android Messages Desktop"
  desc "Desktop Client for Android Messages"
  homepage "https://github.com/LanikSJ/android-messages-desktop"

  livecheck do
    url :url
    strategy :github_latest
  end

  conflicts_with cask: [
    "android-messages",
    "orangedrangon-android-messages",
  ]
  depends_on macos: :ventura

  app "Android Messages.app"

  zap trash: "~/Library/Application Support/android-messages-desktop"
end
