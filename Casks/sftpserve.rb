cask "sftpserve" do
  version "1.0.14"
  sha256 "1401e72ef8a49597b8f83a260409227b2cccab382a834c296d6e8f4c4ddb39fa"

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
