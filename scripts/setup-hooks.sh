#!/bin/bash

# Setup script to configure Git hooks for FlashTero
# Run this once after cloning the repository

set -e

GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

echo -e "${YELLOW}Setting up Git hooks for FlashTero...${NC}"

# Configure Git to use .githooks directory
git config core.hooksPath .githooks

echo -e "${GREEN}Git hooks configured successfully.${NC}"
echo ""
echo "The following hooks are now active:"
echo "  - post-merge: Generates merge review documentation using Claude Code"
echo ""
echo "Reviews will be saved to: auto_documentation/merge_<hash>_<timestamp>.md"
echo ""
echo "You can also manually generate a review with: claude /merge-review"
