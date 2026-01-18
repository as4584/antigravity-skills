#!/bin/bash
# Antigravity Skills Deployment Script for Linux/WSL
# This script sets up global access to Superpowers and WSHobson Agents skills

set -e

echo "======================================"
echo "Antigravity Skills Deployment"
echo "======================================"
echo ""

# Configuration
SKILLS_DIR="/home/lex/skills-master"
ANTIGRAVITY_CONFIG="$HOME/.gemini/antigravity"
REPO_URL="https://github.com/as4584/antigravity-skills.git"

# Step 1: Clone or update repository
echo "Step 1: Setting up skills repository..."
if [ -d "$SKILLS_DIR" ]; then
    echo "  → Skills directory exists, updating..."
    cd "$SKILLS_DIR"
    git pull origin main
else
    echo "  → Cloning skills repository..."
    mkdir -p /home/lex
    cd /home/lex
    git clone "$REPO_URL" skills-master
fi
echo "  ✓ Repository ready"
echo ""

# Step 2: Set environment variable
echo "Step 2: Configuring environment variable..."
if ! grep -q "ANTIGRAVITY_SKILLS_PATH" ~/.bashrc; then
    echo 'export ANTIGRAVITY_SKILLS_PATH=/home/lex/skills-master' >> ~/.bashrc
    echo "  ✓ Added ANTIGRAVITY_SKILLS_PATH to ~/.bashrc"
else
    echo "  → ANTIGRAVITY_SKILLS_PATH already configured"
fi
export ANTIGRAVITY_SKILLS_PATH=/home/lex/skills-master
echo ""

# Step 3: Create Antigravity config directory
echo "Step 3: Setting up Antigravity configuration..."
mkdir -p "$ANTIGRAVITY_CONFIG/skills"
echo "  ✓ Config directory created"
echo ""

# Step 4: Create symbolic link
echo "Step 4: Creating symbolic link..."
if [ -L "$ANTIGRAVITY_CONFIG/skills/global" ]; then
    rm "$ANTIGRAVITY_CONFIG/skills/global"
fi
ln -s "$SKILLS_DIR" "$ANTIGRAVITY_CONFIG/skills/global"
echo "  ✓ Symbolic link created"
echo ""

# Step 5: Create skills configuration file
echo "Step 5: Creating skills configuration..."
cat > "$ANTIGRAVITY_CONFIG/skills.json" << 'EOF'
{
  "skills_paths": [
    "/home/lex/skills-master/superpowers/skills",
    "/home/lex/skills-master/agents-wshobson/plugins"
  ],
  "auto_load": true,
  "progressive_disclosure": true,
  "skill_repositories": [
    {
      "name": "superpowers",
      "path": "/home/lex/skills-master/superpowers",
      "type": "workflow",
      "enabled": true,
      "skills_count": 14
    },
    {
      "name": "wshobson-agents",
      "path": "/home/lex/skills-master/agents-wshobson",
      "type": "domain-specific",
      "enabled": true,
      "skills_count": 120,
      "agents_count": 100,
      "plugins_count": 68
    }
  ]
}
EOF
echo "  ✓ Configuration file created"
echo ""

# Step 6: Verify installation
echo "Step 6: Verifying installation..."
SKILL_COUNT=$(find "$SKILLS_DIR" -name "SKILL.md" 2>/dev/null | wc -l)
echo "  → Found $SKILL_COUNT skill files"

if [ -d "$SKILLS_DIR/superpowers/skills" ]; then
    echo "  ✓ Superpowers skills accessible"
else
    echo "  ✗ Warning: Superpowers skills not found"
fi

if [ -d "$SKILLS_DIR/agents-wshobson/plugins" ]; then
    echo "  ✓ WSHobson Agents plugins accessible"
else
    echo "  ✗ Warning: WSHobson Agents plugins not found"
fi

if [ -L "$ANTIGRAVITY_CONFIG/skills/global" ]; then
    echo "  ✓ Symbolic link verified"
else
    echo "  ✗ Warning: Symbolic link not found"
fi
echo ""

# Step 7: Set permissions
echo "Step 7: Setting permissions..."
chmod -R 755 "$SKILLS_DIR"
echo "  ✓ Permissions set"
echo ""

# Summary
echo "======================================"
echo "Deployment Complete!"
echo "======================================"
echo ""
echo "Skills Location: $SKILLS_DIR"
echo "Config Location: $ANTIGRAVITY_CONFIG"
echo "Environment Variable: ANTIGRAVITY_SKILLS_PATH=$SKILLS_DIR"
echo ""
echo "Available Skills:"
echo "  • Superpowers: 14 workflow skills"
echo "  • WSHobson Agents: 120 domain skills, 100 agents, 68 plugins"
echo ""
echo "Next Steps:"
echo "  1. Restart your shell or run: source ~/.bashrc"
echo "  2. Verify: echo \$ANTIGRAVITY_SKILLS_PATH"
echo "  3. Test with Antigravity by asking it to list available skills"
echo ""
echo "To update skills in the future, run:"
echo "  cd $SKILLS_DIR && git pull"
echo ""
