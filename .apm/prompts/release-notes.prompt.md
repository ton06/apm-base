---
description: Draft release notes from the changes since a given git ref.
input:
  - ref: "Git ref to compare against, such as v0.1.0 or HEAD~5"
---

Summarize the user-facing changes since ${input:ref}.

Group the items into Added, Changed, Fixed, and Removed. Reference the relevant
commits or files when useful, and skip internal-only refactors.
