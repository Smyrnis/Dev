Never add `Co-Authored-By` lines, "Generated with Claude Code" lines or any other AI signature to commits or pull requests.

When a team, agent or task is done and has delivered its report, close its tmux pane (`tmux list-panes -a`, then `tmux kill-pane -t <id>` on that pane only). Never close panes of other sessions or the one this session runs in.
