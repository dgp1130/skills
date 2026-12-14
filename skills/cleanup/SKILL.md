---
name: cleanup
description: >-
  Kills running servers, closes active resources, and deletes files that are no longer needed.
---

# Cleanup

Clean up resources created during this session:

* Stop any running servers.
* Kill child processes.
* Delete temporary files or scripts.
* For any created branches, check if they have been merged to `main`. If so, delete the branch
  locally and remotely. If not, leave the branch and mention it in your summary at the end.
* Remove workspaces or worktrees created solely for or by you of existing repositories. Delete the
  actual directory on disk as well, including any untracked files.

Exceptions:

* Never delete your brain directory.
* Do not delete any generated markdown documents.
* Do not delete branches or untracked files in worktrees not created by you or for your sole use.
* Note any other resources the user might want to clean up that you were not sure about.

Provide a concise summary of what was cleaned up and anything left alone.
