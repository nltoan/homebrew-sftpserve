cask "sftpserve" do
  version "1.0.11"
  sha256 "764b30aee1c65495b1184dcf16db4af49feacb9313d4f9c65cff1e86d2f599bc"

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
