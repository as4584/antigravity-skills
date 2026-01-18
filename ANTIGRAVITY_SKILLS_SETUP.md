# Antigravity Skills Global Setup

This guide explains how to make the Superpowers and WSHobson Agents skills available globally to Antigravity across all your servers.

## Skills Location

**Current Location**: `C:\home\lex\skills-master`

This directory contains:
- `superpowers/` - 14 workflow and development skills
- `agents-wshobson/` - 120 specialized domain skills, 100 agents, 68 plugins
- `ANTIGRAVITY_SKILLS_SUMMARY.md` - Analysis of Superpowers
- `WSHOBSON_AGENTS_SUMMARY.md` - Analysis of WSHobson Agents

## Option 1: Environment Variable (Recommended)

Set a global environment variable that Antigravity can reference:

### Windows (PowerShell - Run as Administrator)

```powershell
# Set system-wide environment variable
[System.Environment]::SetEnvironmentVariable(
    'ANTIGRAVITY_SKILLS_PATH',
    'C:\home\lex\skills-master',
    [System.EnvironmentVariableTarget]::Machine
)

# Verify
$env:ANTIGRAVITY_SKILLS_PATH
```

### Linux/WSL

```bash
# Add to /etc/environment for system-wide access
echo 'ANTIGRAVITY_SKILLS_PATH=/home/lex/skills-master' | sudo tee -a /etc/environment

# Or add to ~/.bashrc for user-level
echo 'export ANTIGRAVITY_SKILLS_PATH=/home/lex/skills-master' >> ~/.bashrc
source ~/.bashrc

# Verify
echo $ANTIGRAVITY_SKILLS_PATH
```

## Option 2: Symbolic Link to Antigravity Config

Create a symbolic link in Antigravity's configuration directory:

### Windows (PowerShell - Run as Administrator)

```powershell
# Find Antigravity config directory (usually in .gemini)
$antigravityConfig = "$env:USERPROFILE\.gemini\antigravity"

# Create skills directory if it doesn't exist
New-Item -ItemType Directory -Force -Path "$antigravityConfig\skills"

# Create symbolic link
New-Item -ItemType SymbolicLink -Path "$antigravityConfig\skills\global" -Target "C:\home\lex\skills-master"
```

### Linux/WSL

```bash
# Find Antigravity config directory
ANTIGRAVITY_CONFIG="$HOME/.gemini/antigravity"

# Create skills directory
mkdir -p "$ANTIGRAVITY_CONFIG/skills"

# Create symbolic link
ln -s /home/lex/skills-master "$ANTIGRAVITY_CONFIG/skills/global"
```

## Option 3: Git Clone on Each Server

For servers, clone the GitHub repository:

```bash
# On each server
cd /home/lex
git clone https://github.com/as4584/antigravity-skills.git skills-master

# Set environment variable
echo 'export ANTIGRAVITY_SKILLS_PATH=/home/lex/skills-master' >> ~/.bashrc
source ~/.bashrc
```

## Option 4: Antigravity Skills Configuration File

Create a configuration file that Antigravity reads on startup:

### Create Config File

**Location**: `~/.gemini/antigravity/skills.json` or `C:\Users\AlexS\.gemini\antigravity\skills.json`

```json
{
  "skills_paths": [
    "C:\\home\\lex\\skills-master\\superpowers\\skills",
    "C:\\home\\lex\\skills-master\\agents-wshobson\\plugins"
  ],
  "auto_load": true,
  "progressive_disclosure": true,
  "skill_repositories": [
    {
      "name": "superpowers",
      "path": "C:\\home\\lex\\skills-master\\superpowers",
      "type": "workflow",
      "enabled": true
    },
    {
      "name": "wshobson-agents",
      "path": "C:\\home\\lex\\skills-master\\agents-wshobson",
      "type": "domain-specific",
      "enabled": true
    }
  ]
}
```

### Linux/WSL Version

```json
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
      "enabled": true
    },
    {
      "name": "wshobson-agents",
      "path": "/home/lex/skills-master/agents-wshobson",
      "type": "domain-specific",
      "enabled": true
    }
  ]
}
```

## How Antigravity Should Load Skills

### Superpowers Skills (14 skills)

Located in: `skills-master/superpowers/skills/`

Each skill has a `SKILL.md` file with:
- YAML frontmatter (name, description)
- Detailed instructions
- When to use criteria

**Example Loading**:
```
skills-master/superpowers/skills/
├── brainstorming/SKILL.md
├── test-driven-development/SKILL.md
├── systematic-debugging/SKILL.md
├── writing-plans/SKILL.md
└── ... (10 more)
```

### WSHobson Agents Skills (120 skills)

Located in: `skills-master/agents-wshobson/plugins/*/skills/`

Each plugin contains multiple skills:

**Example Loading**:
```
skills-master/agents-wshobson/plugins/
├── python-development/skills/
│   ├── async-python-patterns/SKILL.md
│   ├── python-testing-patterns/SKILL.md
│   └── ... (3 more)
├── kubernetes-operations/skills/
│   ├── k8s-manifest-generator/SKILL.md
│   └── ... (3 more)
└── ... (66 more plugins)
```

## Verification

After setup, verify Antigravity can access the skills:

### Check Environment Variable

```powershell
# Windows
$env:ANTIGRAVITY_SKILLS_PATH

# Linux
echo $ANTIGRAVITY_SKILLS_PATH
```

### Check Symbolic Link

```powershell
# Windows
Get-Item "$env:USERPROFILE\.gemini\antigravity\skills\global"

# Linux
ls -la ~/.gemini/antigravity/skills/global
```

### Test Skill Loading

Ask Antigravity to:
1. List available skills
2. Use a specific skill (e.g., "Use test-driven-development skill")
3. Check if skills auto-activate based on context

## Server Deployment

For deploying to multiple servers:

### 1. Create Deployment Script

**deploy-skills.sh** (Linux):
```bash
#!/bin/bash

# Clone or update skills repository
if [ -d "/home/lex/skills-master" ]; then
    cd /home/lex/skills-master
    git pull
else
    cd /home/lex
    git clone https://github.com/as4584/antigravity-skills.git skills-master
fi

# Set environment variable
if ! grep -q "ANTIGRAVITY_SKILLS_PATH" ~/.bashrc; then
    echo 'export ANTIGRAVITY_SKILLS_PATH=/home/lex/skills-master' >> ~/.bashrc
fi

# Create Antigravity config directory
mkdir -p ~/.gemini/antigravity/skills

# Create symbolic link
ln -sf /home/lex/skills-master ~/.gemini/antigravity/skills/global

echo "Skills deployed successfully!"
echo "Please restart your shell or run: source ~/.bashrc"
```

**deploy-skills.ps1** (Windows):
```powershell
# Clone or update skills repository
if (Test-Path "C:\home\lex\skills-master") {
    Set-Location "C:\home\lex\skills-master"
    git pull
} else {
    Set-Location "C:\home\lex"
    git clone https://github.com/as4584/antigravity-skills.git skills-master
}

# Set environment variable (requires admin)
[System.Environment]::SetEnvironmentVariable(
    'ANTIGRAVITY_SKILLS_PATH',
    'C:\home\lex\skills-master',
    [System.EnvironmentVariableTarget]::Machine
)

# Create Antigravity config directory
New-Item -ItemType Directory -Force -Path "$env:USERPROFILE\.gemini\antigravity\skills"

# Create symbolic link (requires admin)
New-Item -ItemType SymbolicLink -Force -Path "$env:USERPROFILE\.gemini\antigravity\skills\global" -Target "C:\home\lex\skills-master"

Write-Host "Skills deployed successfully!"
Write-Host "Please restart your PowerShell session."
```

### 2. Run Deployment

```bash
# Linux
chmod +x deploy-skills.sh
./deploy-skills.sh

# Windows (Run as Administrator)
powershell -ExecutionPolicy Bypass -File deploy-skills.ps1
```

## Updating Skills

To update skills across all servers:

```bash
# Pull latest changes
cd /home/lex/skills-master
git pull origin main

# Or on Windows
cd C:\home\lex\skills-master
git pull origin main
```

## Skill Discovery

Antigravity should discover skills by:

1. **Scanning ANTIGRAVITY_SKILLS_PATH** environment variable
2. **Reading skills.json** configuration file
3. **Following symbolic links** in ~/.gemini/antigravity/skills/
4. **Auto-detecting SKILL.md** files in standard locations

## Progressive Disclosure

For optimal token efficiency, implement progressive disclosure:

1. **Load metadata only** (YAML frontmatter) - ~50 tokens per skill
2. **Load instructions** when skill is activated - ~2,000 tokens
3. **Load resources** on demand - ~3,000 tokens

This allows 120+ skills to be available with minimal token overhead.

## Recommended Setup

For best results, use **Option 1 (Environment Variable) + Option 2 (Symbolic Link)**:

1. Set `ANTIGRAVITY_SKILLS_PATH` environment variable
2. Create symbolic link in Antigravity config
3. Deploy to servers via Git clone + deployment script

This provides:
- ✅ Global access across all sessions
- ✅ Easy updates via git pull
- ✅ Consistent paths across servers
- ✅ Fallback if one method fails

## Troubleshooting

### Skills Not Loading

1. Check environment variable: `echo $ANTIGRAVITY_SKILLS_PATH`
2. Verify path exists: `ls -la /home/lex/skills-master`
3. Check symbolic link: `ls -la ~/.gemini/antigravity/skills/global`
4. Verify SKILL.md files: `find /home/lex/skills-master -name "SKILL.md" | wc -l` (should show 134)

### Permission Issues

```bash
# Fix ownership
sudo chown -R $USER:$USER /home/lex/skills-master

# Fix permissions
chmod -R 755 /home/lex/skills-master
```

### Git Issues on Servers

```bash
# If git clone fails, check SSH keys
ssh -T git@github.com

# Or use HTTPS with token
git clone https://YOUR_TOKEN@github.com/as4584/antigravity-skills.git
```

## Next Steps

1. Choose your preferred setup method (Environment Variable recommended)
2. Run the setup commands
3. Verify skills are accessible
4. Test with Antigravity by asking it to use a specific skill
5. Deploy to servers using the deployment script

---

**Repository**: https://github.com/as4584/antigravity-skills.git  
**Skills Count**: 134 total (14 Superpowers + 120 WSHobson)  
**Last Updated**: January 17, 2026
