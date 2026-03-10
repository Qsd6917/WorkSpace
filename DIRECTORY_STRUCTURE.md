# Workspace Directory Structure

## Overview
```
/workspace
├── README.md                        # Main workspace documentation
├── .git/                          # Git repository files
├── .claude/                       # Claude Code configuration
├── self-improving-agent/          # Self-improving AI agent system
│   ├── README.md                  # Self-improving agent documentation
│   ├── IMPLEMENTATION_SUMMARY.md  # Implementation details
│   ├── test-setup.sh              # Test script
│   └── hooks/                     # Hook scripts for the system
│       ├── pre-tool.sh            # Pre-tool execution hook
│       ├── post-bash.sh           # Post-Bash execution hook
│       └── session-end.sh         # Session end hook
├── config/                        # Configuration files
├── docs/                          # Documentation files
│   ├── AGENTS.md
│   ├── HEARTBEAT.md
│   ├── IDENTITY.md
│   ├── SOUL.md
│   ├── TOOLS.md
│   └── USER.md
├── scripts/                       # Utility scripts
│   └── README.md                  # Scripts directory documentation
└── archive/                       # Archived projects and resources
    ├── projects/                  # Archived project repositories
    ├── tools/                     # Archived tools and utilities
    ├── personal/                  # Personal projects
    └── memories/                  # Memory system (for self-improving agent)
```

## Active Components

### self-improving-agent
The core component implemented in this session - a self-improving AI system based on 2025 research in lifelong learning for AI agents. This system features:
- Multi-memory architecture (semantic, episodic, working memory)
- Hook-based learning system
- Self-correction mechanisms
- Pattern abstraction capabilities

### config
Configuration files and settings for various tools and systems.

### docs
Centralized documentation for the workspace and various components.

## Archive Structure

The archive contains previously active projects and resources that are no longer in active development but are preserved for reference.

## Maintenance

To maintain this structure:
1. Place new projects in the appropriate archive subdirectory when deactivating
2. Keep active project files in the root or relevant active directories
3. Update this documentation when adding new major components