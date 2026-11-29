package = "task-backlog-age-report"
version = "1.0.0-1"
source = {
   url = "git+https://github.com/jaizendra-netizen/task-backlog-age-report.git",
   tag = "v1.0.0"
}
description = {
   summary = "Age bands, per owner medians and the oldest open tasks from a CSV of tasks.",
   detailed = "Lua library and command line: from a CSV of tasks (task_id, owner, created_on, status) and a --today date you pass in, report the open tasks in fixed age bands, per owner count, median age, oldest age and share older than 30 days, and the 10 oldest open tasks. Offline, no dependencies, never reads the clock.",
   homepage = "https://www.onegtmlab.dev/tool-directory/compare/close-vs-hubspot",
   license = "MIT"
}
dependencies = {
   "lua >= 5.3"
}
build = {
   type = "builtin",
   modules = {
      ["task_backlog_age_report"] = "task_backlog_age_report/init.lua"
   },
   install = {
      bin = { ["task-backlog-age-report"] = "bin/task-backlog-age-report" }
   }
}
