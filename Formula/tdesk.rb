class Tdesk < Formula
  desc "Manage Desk tasks and projects and call workspace APIs"
  homepage "https://github.com/terramine-desk/tdesk"
  url "https://github.com/terramine-desk/tdesk/releases/download/v1.3.0/tdesk-1.3.0.tar.gz"
  sha256 "36037e202205e0f5f5d706d6bb7044b2fb19c27940e376fcfb9bdb5b3acedfa1"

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
    assert_match "Signed out", shell_output("#{bin}/tdesk auth status 2>&1", 1)
  end
end
