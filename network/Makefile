# Regenerate firewall.md from the exported rules.
firewall.md: firewall.json firewall.jq descriptions.json
	jq -r --arg format md --slurpfile descriptions descriptions.json -f firewall.jq firewall.json > $@
