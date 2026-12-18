# Docs

When generating markdown documents for me to view or eventually turn into a
Google Doc, follow these rules.

* Do not **ever** generate horizontal rules or lines as a separate.
* Do not number section headers.
* Nest section headers correctly (start with the title, then h1, then h2,
  etc.)
* Any resource references such as file paths should be clickable links pointing to canonical
  locations.
* Spell out acronyms the first time you use them.
* Don't spell out very common acronyms (ex. API, HTML, RPC), we can assume the reader knows those
  terms.
* Docs are standalone artifacts outside the context of chat conversation, ensure the prior chat does
  not "leak" into the doc with statements like "After deciding against X, we will pursue Y", just
  say "We will pursue Y", X is a no-longer relevant detail from prior in the chat.
* Use Mermaid for diagrams. Do *not* use ASCII for diagrams.
  * Keep node labels short and simple to be more legible visually.
  * If more explanation is necessary, put it before or after the diagram, not in the nodes.
* Keep statements focused on one level of abstraction where appropriate, avoid crossing levels of
  abstraction such as by referencing source code or symbol names unless drawing that distinction
  is the point of the statement or you're backing up your claim with a source.

```md
<!-- Bad, unnecessary details -->

Antigravity doesn't support automatically loading `~/.zshenv` by default because it returns early
in WSL environments due to X forwarding using a distinct code path (`loadEnvironment`,
`prepareToolCall`, `x_server.ts`).

<!-- Good, omits arbitrary details, cites a source with minimal distraction -->

Antigravity doesn't support automatically loading scripts in tool calls on WSL (b/12345).
```
