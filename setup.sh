#!/bin/bash

# Solo SaaS Agent Workforce Setup Script
# Usage: ./setup.sh [project-directory]

set -e

PROJECT_DIR=${1:-$(pwd)}
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "🚀 Setting up Solo SaaS Agent Workforce..."
echo "Project directory: $PROJECT_DIR"

# Create .claude directory structure
echo "📁 Creating .claude directory structure..."
mkdir -p "$PROJECT_DIR/.claude/agents/product"
mkdir -p "$PROJECT_DIR/.claude/agents/engineering" 
mkdir -p "$PROJECT_DIR/.claude/agents/marketing"
mkdir -p "$PROJECT_DIR/.claude/agents/sales"
mkdir -p "$PROJECT_DIR/.claude/agents/operations"

# Copy all agent files
echo "🤖 Installing agents..."
cp -r "$SCRIPT_DIR/.claude/agents/"* "$PROJECT_DIR/.claude/agents/"

# Verify installation
AGENT_COUNT=$(find "$PROJECT_DIR/.claude/agents" -name "*.md" | wc -l)
echo "✅ Installed $AGENT_COUNT agents successfully!"

echo ""
echo "🎯 Quick Start:"
echo "1. cd $PROJECT_DIR"
echo "2. claude"
echo "3. Try: 'Use feature-architect to analyze our user feedback'"
echo ""
echo "📚 Documentation: https://github.com/yourusername/solo-saas-agents"
echo "💬 Community: [Your Discord/Twitter links]"
echo ""
echo "Happy building! 🚀"