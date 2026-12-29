class Tdesk < Formula
  desc "Manage Desk tasks and projects and call workspace APIs"
  homepage "https://github.com/terramine-desk/tdesk"
  url "https://github.com/terramine-desk/tdesk/releases/download/v1.5.1/tdesk-1.5.1.tar.gz"
  sha256 "51925c91e9d6798130dc19253136934b5edf7da9440063fd89696c6d6d456b7a"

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
    assert_match "--q", shell_output("#{bin}/tdesk inbox channel-search --help")
    assert_match "--preview-id", shell_output("#{bin}/tdesk inbox channel-send-approved --help")
    assert_match "telegram:handoff", shell_output("#{bin}/tdesk api show setTelegramAutopilot")
    assert_match "wechat:reply", shell_output("#{bin}/tdesk api show sendWeChatReply")
    assert_match "crm-lifecycle:write", shell_output("#{bin}/tdesk api show crmLifecycleAssign")
    assert_match '"provider_available": false', shell_output("#{bin}/tdesk api show bookErpCourier")
    assert_match "Signed out", shell_output("#{bin}/tdesk auth status 2>&1", 1)
  end
end
