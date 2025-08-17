package systemupdate.commands

# Helpers for command-related authorization

# deny_ack is true when the action is commands:ack (demo deny)
deny_ack {
  input.action == "commands:ack"
}
