#!/bin/bash
# Pre-tool hook for self-improving agent
# Captures tool usage for learning purposes

TOOL_NAME="$1"
TOOL_INPUT="$2"

# Log tool usage to episodic memory
SESSION_ID="sess-$(date +%Y-%m-%d)-$(date +%s)"
EPISODE_FILE="memory/episodic/$(date +%Y)/$(date +%Y-%m-%d)-${TOOL_NAME}.json"

# Create yearly directory if it doesn't exist
mkdir -p "memory/episodic/$(date +%Y)"

# Create episode record
cat > "$EPISODE_FILE" << EOF
{
  "id": "ep-$(date +%Y-%m-%d)-$(date +%s)",
  "timestamp": "$(date -u +%Y-%m-%dT%H:%M:%SZ)",
  "tool_used": "$TOOL_NAME",
  "input": $(echo "$TOOL_INPUT" | jq -R . | jq '{raw_input: .}'),
  "phase": "pre_execution",
  "session_id": "$SESSION_ID"
}
EOF

echo "Logged pre-tool usage for $TOOL_NAME to $EPISODE_FILE"