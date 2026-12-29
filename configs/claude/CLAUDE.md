Never add `Co-Authored-By` lines, "Generated with Claude Code" lines or any other AI signature to commits or pull requests.

When a team, agent or task is done and has delivered its report, shut it down properly: stop it with `TaskStop` (teammate name as `task_id`) and close its tmux pane (`tmux list-panes -a`, then `tmux kill-pane -t <id>` on that pane only). Killing the pane alone leaves it listed as running. Never close panes of other sessions or the one this session runs in. Before saying nothing is running, check `ListAgents` too.
