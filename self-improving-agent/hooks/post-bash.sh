#!/bin/bash
# Post-Bash hook for self-improving agent
# Analyzes results and captures learning from Bash commands

TOOL_OUTPUT="$1"
EXIT_CODE="$2"

# Determine if this was an error condition
if [ "$EXIT_CODE" -ne 0 ]; then
    EVENT_TYPE="error"
    SESSION_STATUS="error_detected"
else
    EVENT_TYPE="success"
    SESSION_STATUS="completed"
fi

# Log result to episodic memory
SESSION_ID="sess-$(date +%Y-%m-%d)-$(date +%s)"
EPISODE_FILE="memory/episodic/$(date +%Y)/$(date +%Y-%m-%d)-bash-$(date +%H%M%S).json"

# Create yearly directory if it doesn't exist
mkdir -p "memory/episodic/$(date +%Y)"

# Create episode record
cat > "$EPISODE_FILE" << EOF
{
  "id": "ep-$(date +%Y-%m-%d)-$(date +%s)",
  "timestamp": "$(date -u +%Y-%m-%dT%H:%M:%SZ)",
  "tool_used": "Bash",
  "exit_code": $EXIT_CODE,
  "event_type": "$EVENT_TYPE",
  "output_preview": $(echo "$TOOL_OUTPUT" | head -c 500 | jq -R .),
  "session_id": "$SESSION_ID",
  "phase": "post_execution"
}
EOF

echo "Logged post-Bash event to $EPISODE_FILE (exit code: $EXIT_CODE)"

# If there was an error, trigger self-correction process
if [ "$EXIT_CODE" -ne 0 ]; then
    echo "Error detected, initiating self-correction process..."

    # Store error details in working memory for self-correction
    ERROR_FILE="memory/working/last_error.json"
    cat > "$ERROR_FILE" << EOF
{
  "id": "err-$(date +%Y-%m-%d)-$(date +%s)",
  "timestamp": "$(date -u +%Y-%m-%dT%H:%M:%SZ)",
  "exit_code": $EXIT_CODE,
  "output": $(echo "$TOOL_OUTPUT" | jq -R .),
  "context": "Bash command failed during execution",
  "needs_correction": true
}
EOF

    echo "Error details stored in $ERROR_FILE for self-correction analysis"
fi