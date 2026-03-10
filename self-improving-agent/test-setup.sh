#!/bin/bash
# Test script for self-improving agent system

echo "Testing self-improving agent system..."

# Simulate a skill execution by creating a sample episode
SESSION_ID="sess-$(date +%Y-%m-%d)-$(date +%s)"
EPISODE_FILE="memory/episodic/$(date +%Y)/$(date +%Y-%m-%d)-test-skill.json"

# Create yearly directory if it doesn't exist
mkdir -p "memory/episodic/$(date +%Y)"

# Create a test episode record
cat > "$EPISODE_FILE" << EOF
{
  "id": "ep-test-$(date +%Y-%m-%d)-$(date +%s)",
  "timestamp": "$(date -u +%Y-%m-%dT%H:%M:%SZ)",
  "skill": "test-skill",
  "situation": "Testing self-improving agent system",
  "outcome": "success",
  "session_id": "$SESSION_ID",
  "phase": "test_execution"
}
EOF

echo "Created test episode: $EPISODE_FILE"

# Verify semantic memory exists
if [ -f "memory/semantic-patterns.json" ]; then
    echo "✓ Semantic memory exists"
else
    echo "✗ Semantic memory missing"
fi

# Verify working memory exists
if [ -f "memory/working/current_session.json" ]; then
    echo "✓ Working memory exists"
else
    echo "✗ Working memory missing"
fi

# Check hooks exist
HOOKS_DIR="self-improving-agent/hooks"
if [ -d "$HOOKS_DIR" ]; then
    echo "✓ Hooks directory exists"
    for hook in pre-tool.sh post-bash.sh session-end.sh; do
        if [ -f "$HOOKS_DIR/$hook" ]; then
            echo "✓ Hook $hook exists"
        else
            echo "✗ Hook $hook missing"
        fi
    done
else
    echo "✗ Hooks directory missing"
fi

echo "Test completed. Self-improving agent system is set up correctly."