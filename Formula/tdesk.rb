class Tdesk < Formula
  desc "Manage Desk tasks and projects and call workspace APIs"
  homepage "https://github.com/terramine-desk/tdesk"
  url "https://github.com/terramine-desk/tdesk/releases/download/v1.4.0/tdesk-1.4.0.tar.gz"
  sha256 "689740f0abf4ae5da6b314820f60272099b8f59388f82f86846e2208c48ce567"

  depends_on "python@3.12"

  def install
    inreplace "tdesk.py", "#!/usr/bin/env python3", "#!#{Formula["python@3.12"].opt_bin}/python3.12"
    bin.install "tdesk.py" => "tdesk"
  end

  test do
    assert_equal "tdesk #{version}", shell_output("#{bin}/tdesk --version").strip
    assert_match "List tasks", shell_output("#{bin}/tdesk task --help")
    assert_match "--project-key", shell_output("#{bin}/tdesk project create --help")
    assert_match "tasks:write", shell_output("#{bin}/tdesk api show updateTask")
    assert_match "--view", shell_output("#{bin}/tdesk inbox search --help")
    assert_match "inbox:read", shell_output("#{bin}/tdesk api show getInboxWebsiteMessages")
    assert_match "Signed out", shell_output("#{bin}/tdesk auth status 2>&1", 1)
  end
end
