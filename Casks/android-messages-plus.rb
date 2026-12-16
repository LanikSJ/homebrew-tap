cask "android-messages-plus" do
  version "7.2.0"
  sha256 "13c84c236e1ffaa306554ddfe14e345123de360e4ff139bcc70011afa5711bd6"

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
