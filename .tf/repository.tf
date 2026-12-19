module "repo" {
  source = "../"

  name            = "terraform-github-chaotic-repository"
  description     = "OpenTofu module with the repository settings shared by chaotic-ground repositories."
  topics          = ["opentofu", "terraform-module"]
  required_checks = ["semantic-pull-request", "tofu", "zizmor"]
  github_actions  = var.github_actions
}

import {
  id = "terraform-github-chaotic-repository"
  to = module.repo.github_repository.this
}
import {
  id = "terraform-github-chaotic-repository:30012545"
  to = module.repo.github_repository_ruleset.default
}
import {
  for_each = var.github_actions ? {} : { alerts = 0 }
  id       = "terraform-github-chaotic-repository"
  to       = module.repo.github_repository_vulnerability_alerts.this[each.value]
}
