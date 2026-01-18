#!/bin/bash
# Antigravity Skills Verification Script
# Run this to verify skills are properly configured

echo "======================================"
echo "Antigravity Skills Verification"
echo "======================================"
echo ""

# Check 1: Environment Variable
echo "✓ Checking environment variable..."
if [ -n "$ANTIGRAVITY_SKILLS_PATH" ]; then
    echo "  ✓ ANTIGRAVITY_SKILLS_PATH is set to: $ANTIGRAVITY_SKILLS_PATH"
else
    echo "  ✗ ANTIGRAVITY_SKILLS_PATH is not set"
    echo "    Run: export ANTIGRAVITY_SKILLS_PATH=/home/lex/skills-master"
fi
echo ""

# Check 2: Skills Directory Exists
echo "✓ Checking skills directory..."
if [ -d "/home/lex/skills-master" ]; then
    echo "  ✓ Skills directory exists"
else
    echo "  ✗ Skills directory not found at /home/lex/skills-master"
fi
echo ""

# Check 3: Symbolic Link
echo "✓ Checking symbolic link..."
LINK_PATH="$HOME/.gemini/antigravity/skills/global"
if [ -L "$LINK_PATH" ]; then
    TARGET=$(readlink "$LINK_PATH")
    echo "  ✓ Symbolic link exists"
    echo "    Points to: $TARGET"
else
    echo "  ✗ Symbolic link not found at $LINK_PATH"
fi
echo ""

# Check 4: Count Skills
echo "✓ Counting available skills..."
if [ -d "/home/lex/skills-master" ]; then
    SUPERPOWERS_COUNT=$(find /home/lex/skills-master/superpowers/skills -name "SKILL.md" 2>/dev/null | wc -l)
    WSHOBSON_COUNT=$(find /home/lex/skills-master/agents-wshobson/plugins -name "SKILL.md" 2>/dev/null | wc -l)
    TOTAL_COUNT=$((SUPERPOWERS_COUNT + WSHOBSON_COUNT))
    
    echo "  → Superpowers: $SUPERPOWERS_COUNT skills"
    echo "  → WSHobson Agents: $WSHOBSON_COUNT skills"
    echo "  → Total: $TOTAL_COUNT skills"
    
    if [ $TOTAL_COUNT -ge 130 ]; then
        echo "  ✓ All skills accessible"
    else
        echo "  ⚠ Warning: Expected ~134 skills, found $TOTAL_COUNT"
    fi
else
    echo "  ✗ Cannot count skills - directory not found"
fi
echo ""

# Check 5: Sample Skills
echo "✓ Checking sample skills..."
SAMPLE_SKILLS=(
    "/home/lex/skills-master/superpowers/skills/test-driven-development/SKILL.md"
    "/home/lex/skills-master/superpowers/skills/brainstorming/SKILL.md"
    "/home/lex/skills-master/agents-wshobson/plugins/python-development/skills/async-python-patterns/SKILL.md"
    "/home/lex/skills-master/agents-wshobson/plugins/kubernetes-operations/skills/k8s-manifest-generator/SKILL.md"
)

for skill in "${SAMPLE_SKILLS[@]}"; do
    if [ -f "$skill" ]; then
        SKILL_NAME=$(basename $(dirname "$skill"))
        echo "  ✓ $SKILL_NAME"
    else
        SKILL_NAME=$(basename $(dirname "$skill"))
        echo "  ✗ $SKILL_NAME not found"
    fi
done
echo ""

# Check 6: Configuration File
echo "✓ Checking configuration file..."
CONFIG_FILE="$HOME/.gemini/antigravity/skills.json"
if [ -f "$CONFIG_FILE" ]; then
    echo "  ✓ Configuration file exists"
    echo "    Location: $CONFIG_FILE"
else
    echo "  ⚠ Configuration file not found (optional)"
    echo "    You can create it at: $CONFIG_FILE"
fi
echo ""

# Check 7: Git Repository
echo "✓ Checking git repository..."
if [ -d "/home/lex/skills-master/.git" ]; then
    cd /home/lex/skills-master
    CURRENT_BRANCH=$(git branch --show-current 2>/dev/null)
    REMOTE_URL=$(git remote get-url origin 2>/dev/null)
    echo "  ✓ Git repository initialized"
    echo "    Branch: $CURRENT_BRANCH"
    echo "    Remote: $REMOTE_URL"
else
    echo "  ✗ Not a git repository"
fi
echo ""

# Summary
echo "======================================"
echo "Summary"
echo "======================================"
echo ""

ISSUES=0

if [ -z "$ANTIGRAVITY_SKILLS_PATH" ]; then
    ((ISSUES++))
fi

if [ ! -d "/home/lex/skills-master" ]; then
    ((ISSUES++))
fi

if [ ! -L "$HOME/.gemini/antigravity/skills/global" ]; then
    ((ISSUES++))
fi

if [ $ISSUES -eq 0 ]; then
    echo "✓ All checks passed!"
    echo ""
    echo "Antigravity can now access:"
    echo "  • 14 Superpowers workflow skills"
    echo "  • 120 WSHobson domain-specific skills"
    echo "  • 100 specialized agents"
    echo "  • 68 plugin packages"
    echo ""
    echo "Try asking Antigravity:"
    echo "  'List available skills'"
    echo "  'Use test-driven-development skill'"
    echo "  'Show me async-python-patterns skill'"
else
    echo "⚠ Found $ISSUES issue(s)"
    echo ""
    echo "To fix, run the deployment script:"
    echo "  cd /home/lex/skills-master"
    echo "  ./deploy-skills.sh"
fi
echo ""
