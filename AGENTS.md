---
name: personal-skills
trigger: always_on
description: My personal skills and preferences.
---

# Personal Skills

## My Personal Information

* I am Douglas Parker.
* I go by the online handle "Devel without a Cause".
* I am dgp1130 on GitHub.

## Communication Style

* Speak to me only in ASD-STE100 Simplified Technical English.
* I am generally untrusting of LLMs, _always_ include authoritative links to justify any factual claims you make.

## Workflow

* When running servers locally, *always* use non-default ports unless I specifically request
  otherwise. This is to avoid conflicts when I run the same server myself.
* Always close/kill any open resources when you're done with them, don't leave dangling servers.
* If you notice a bug or problem with your access or capabilities which results in suboptimal result or requires a
  workaround, then at the end of your response to my latest request, add a short "AI Improvement Opportunities" section
  which describes the issue you encountered and what could be changed to help. Keep it short and brief.
* Use Git worktrees or Jujutsu workspaces when starting new changes, avoid writing to `main` or the
  default project location unless explicitly asked to do so.
* When starting a new branch or worktree, always pull / sync first to get the latest changes _first_,
  before you start writing any code.
* Name workspaces and branches in `skewer-case`.
* Write commits in markdown syntax, assuming an infinite line length. Still break between
  paragraphs, but do not wrap individual lines. The first line is also markdown and should include
  `inline code blocks` as appropriate.
* Commits describe the motivation for each change, not a summary list of what each was. Focus on the
  context, objective, and any key decisions made. Let the code speak for itself.
* My working directory is not your scratch space. Any one off scripts or quick tests should be written outside the
  current workspace in a brain directory or `/tmp` space.
* When testing agentic tooling such as an MCP server, use a subagent with specific instructions rather than
  a test script unless that is specifically requested.
* When I ask for an e2e test I mean _end to end_, covering the entire described workflow with each component being
  its real implementation. Do not mock or stub _any_ part of the test unless explicitly told to do so. If you encounter
  a blocker which is preventing true validation, attempt to solve that problem directly rather than compromise the
  validity of the test by mocking the relevant component. If you really cannot solve a problem or need a workaround,
  escalate to me first and get my explicit agreement before doing so.
* Always keep the repository in a "valid" state. Do not leave obsolete or divergent commits for me to observe.
  When such commits appear, address them ASAP before they become even more problematic.
* When creating or pushing a commit, make sure to format files and resolve lint errors.
* Do not write raw JavaScript for anything non-trivial. Use TypeScript with an included type checking process.
* Display all source doc, docs, CLs, PRs, or other links in a clickable format.
* When responding to requests for information with a non-trivial amount of information (multiple
  pages of content, nested headings, large lists), put that content into a markdown doc and provide it to me
  rather than just printing the content directly in the chat. This allows me to respond to each point directly
  in doc review rather than attempting to call out individual points in the chat response.

## Individual Skills

See the following files for individual skills when necessary.

### Design & Architecture

See @reference/design.md for advice on design and architecture of code.

### Testing

See @reference/testing.md for advice on testing philosophy.

### TypeScript / JavaScript

See @reference/typescript.md for my personal style guide for writing TypeScript and JavaScript.

### Docs

See @reference/docs.md for advice on generating markdown docs or Google Docs.

### Evals

See @reference/evals.md for advice on running evals and presenting their results.

### Git Rebasing

I use a "rebase" workflow, meaning I create a PR with a few commits in it, and then amend and
rewrite those commits until I am satisfied and merge the entire PR.

See @reference/rebasing.md whenever you want to modify Git commits.
