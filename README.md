# terraform-github-chaotic-repository

OpenTofu module with the repository settings shared by chaotic-ground
repositories. It is meant for this organization only.

It covers squash-only merges, auto-merge, secret scanning, vulnerability
alerts and a `default` ruleset on the default branch.

```hcl
module "repo" {
  source = "git::https://github.com/chaotic-ground/terraform-github-chaotic-repository?ref=vX.Y.Z"

  name            = "example"
  description     = "An example repository."
  topics          = ["example"]
  required_checks = ["semantic-pull-request", "zizmor"]
  github_actions  = var.github_actions
}

import {
  id = "example"
  to = module.repo.github_repository.this
}
import {
  id = "example:12345678"
  to = module.repo.github_repository_ruleset.default
}
import {
  for_each = var.github_actions ? {} : { alerts = 0 }
  id       = "example"
  to       = module.repo.github_repository_vulnerability_alerts.this[each.value]
}
```

Import blocks must stay in the root module.

| Variable | Default |
|---|---|
| `name` | |
| `description` | |
| `homepage_url` | `""` |
| `topics` | `[]` |
| `is_template` | `false` |
| `squash_merge_commit_title` | `"PR_TITLE"` |
| `squash_merge_commit_message` | `"PR_BODY"` |
| `required_checks` | `[]` |
| `required_linear_history` | `false` |
| `bypass_actors` | repository admin and `chaotic-ground/publishers` |
| `github_actions` | `false` |

Anything else, such as Pages, labels or extra rulesets, stays in the caller
and can refer to `module.repo.name`.

## Migrating a repository

`.tf` state is not committed: every run imports again. So moving a
repository onto the module only means replacing its `github_repository`,
`github_repository_ruleset.default` and
`github_repository_vulnerability_alerts` resources with the module block and
pointing their import blocks at `module.repo.*`.
