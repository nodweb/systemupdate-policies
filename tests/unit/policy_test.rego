package systemupdate_test

import data.systemupdate

# Allow GET by default
test_allow_get_default {
  input := {"method": "GET", "roles": []}
  systemupdate.allow with input as input
}

# Admin role allows non-GET
test_allow_admin_role {
  input := {"method": "POST", "roles": ["admin"]}
  systemupdate.allow with input as input
}

# Deny commands:ack explicitly even for admin
test_deny_commands_ack {
  input := {"method": "POST", "action": "commands:ack", "roles": ["admin"]}
  not systemupdate.allow with input as input
}
