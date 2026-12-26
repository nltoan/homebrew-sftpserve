cask "sftpserve" do
  version "1.0.15"
  sha256 "0ef1030831944462d75fe0e319e6ec6cc8c37d1d8ed629a6300041306d5e8434"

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
