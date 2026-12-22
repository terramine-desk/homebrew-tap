class Tdesk < Formula
  desc "Manage Terramine Desk tasks from the terminal"
  homepage "https://github.com/terramine-desk/tdesk"
  url "https://github.com/terramine-desk/tdesk/releases/download/v1.2.0/tdesk-1.2.0.tar.gz"
  sha256 "77e24bf9db75c62fe8eb207648c18401e45d779e80fb37470470ee312a74b79a"

  depends_on "python@3.12"

  def install
    inreplace "tdesk.py", "#!/usr/bin/env python3", "#!#{Formula["python@3.12"].opt_bin}/python3.12"
    bin.install "tdesk.py" => "tdesk"
  end

  test do
    assert_equal "tdesk #{version}", shell_output("#{bin}/tdesk --version").strip
    assert_match "List tasks", shell_output("#{bin}/tdesk task --help")
    assert_match "Signed out", shell_output("#{bin}/tdesk auth status 2>&1", 1)
  end
end
