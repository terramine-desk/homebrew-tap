# Terramine Desk Homebrew tap

Install the [Terramine Desk CLI](https://github.com/terramine-desk/tdesk) on macOS or Linux.

```sh
brew install terramine-desk/tap/tdesk
tdesk --version
tdesk auth login
tdesk task list --assignee me
```

Enter your workspace URL at the prompt. Open the link printed by the CLI on the same computer to approve read access. Use `tdesk auth login --write` if you also need to change tasks.

Use `brew upgrade terramine-desk/tap/tdesk` to update. To remove the CLI and its local sign-in, run `tdesk auth logout --forget-workspace` before `brew uninstall terramine-desk/tap/tdesk`.
