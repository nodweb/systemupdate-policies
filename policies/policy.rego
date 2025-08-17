package systemupdate

# Top-level allow decision for SystemUpdate-Web
# Query path: data.systemupdate.allow

default allow = false

# Allow all GETs (read-only) by default
allow {
  input.method == "GET"
}

# Allow if subject has admin role
allow {
  some i
  input.roles[i] == "admin"
}

# Example: explicit deny for commands:ack action (mirrors demo in app)
# If an action is explicitly denied, it overrides other allow rules
allow = false {
  input.action == "commands:ack"
}
