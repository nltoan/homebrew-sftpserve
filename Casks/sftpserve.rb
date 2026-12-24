cask "sftpserve" do
  version "1.0.13"
  sha256 "36a5d34ab3d3b02b00775cb92a6b293cf6c4b23022f64514d5d345797d9936da"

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
