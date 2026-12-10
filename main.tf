# Writes a six-line project brief (BRIEF.md) for an AI coding agent.
# Made by the team behind Ninja Builder: https://ninjabuilder.app

locals {
  done_lines  = join("\n", [for d in var.done : "  - ${d}"])
  scope_lines = length(var.out_of_scope) == 0 ? "  - (none)" : join("\n", [for s in var.out_of_scope : "  - ${s}"])
  brief       = <<-EOT
    **For:** ${var.audience}
    **Job:** ${var.job}
    **Done when:**
    ${local.done_lines}
    **Out of scope:**
    ${local.scope_lines}
    **Stack:** ${var.stack}
    **Report:** ${var.report}
  EOT
}

resource "local_file" "brief" {
  filename = var.path
  content  = local.brief
}
