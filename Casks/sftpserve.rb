cask "sftpserve" do
  version "1.0.12"
  sha256 "3d19a031844efece01827db580e212c40276861d734e06872f00010decabcf7b"

  url "https://downloads.sftpserve.com/#{version}/SFTPServe-desktop-#{version}-macos-universal.dmg"
  name "SFTPServe"
  desc "FTP, FTPS and SFTP server for your own computer"
  homepage "https://sftpserve.com/"

  livecheck do
    url "https://downloads.sftpserve.com/latest/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  depends_on :macos

  app "SFTPServe.app"

  zap trash: [
    "~/Library/Application Support/nextserve",
    "~/Library/Application Support/sftpserve",
  ]
end
