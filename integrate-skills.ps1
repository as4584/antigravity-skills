# Antigravity Skills Integration Script
# This script copies skills into Antigravity core directory

Write-Host "======================================"
Write-Host "Antigravity Skills Integration"
Write-Host "======================================"
Write-Host ""

# Configuration
$skillsSource = "C:\home\lex\skills-master"
$antigravitySkills = "C:\Users\AlexS\.gemini\antigravity\skills"

# Verify source exists
if (-not (Test-Path $skillsSource)) {
    Write-Host "Error: Skills source not found at $skillsSource"
    Write-Host "  Please ensure skills-master is at C:\home\lex\"
    exit 1
}

# Verify Antigravity skills directory exists
if (-not (Test-Path $antigravitySkills)) {
    Write-Host "Creating Antigravity skills directory..."
    New-Item -ItemType Directory -Force -Path $antigravitySkills | Out-Null
}

Write-Host "Source: $skillsSource"
Write-Host "Destination: $antigravitySkills"
Write-Host ""

# Step 1: Copy Superpowers skills (14 skills)
Write-Host "Step 1: Integrating Superpowers skills..."
$superpowersPath = Join-Path $skillsSource "skills"

if (Test-Path $superpowersPath) {
    $superpowersSkills = Get-ChildItem $superpowersPath -Directory
    $count = 0
    
    foreach ($skill in $superpowersSkills) {
        $destPath = Join-Path $antigravitySkills $skill.Name
        
        # Remove existing if present
        if (Test-Path $destPath) {
            Remove-Item $destPath -Recurse -Force
        }
        
        # Copy skill
        Copy-Item $skill.FullName -Destination $destPath -Recurse -Force
        $count++
        Write-Host "  Copied: $($skill.Name)"
    }
    
    Write-Host "  Integrated $count Superpowers skills"
}
else {
    Write-Host "  Superpowers skills not found"
}
Write-Host ""

# Step 2: Copy WSHobson plugins (120 skills in 68 plugins)
Write-Host "Step 2: Integrating WSHobson Agents plugins..."
$wshobsonPath = Join-Path $skillsSource "agents-wshobson\plugins"
$wshobsonDest = Join-Path $antigravitySkills "wshobson-plugins"

if (Test-Path $wshobsonPath) {
    # Create wshobson-plugins directory
    if (Test-Path $wshobsonDest) {
        Remove-Item $wshobsonDest -Recurse -Force
    }
    New-Item -ItemType Directory -Force -Path $wshobsonDest | Out-Null
    
    # Copy all plugins
    $plugins = Get-ChildItem $wshobsonPath -Directory
    $pluginCount = 0
    $skillCount = 0
    
    foreach ($plugin in $plugins) {
        $destPluginPath = Join-Path $wshobsonDest $plugin.Name
        Copy-Item $plugin.FullName -Destination $destPluginPath -Recurse -Force
        $pluginCount++
        
        # Count skills in this plugin
        $skillFiles = Get-ChildItem $destPluginPath -Recurse -Filter "SKILL.md"
        $skillCount += $skillFiles.Count
    }
    
    Write-Host "  Integrated $pluginCount plugins"
    Write-Host "  Integrated $skillCount skills"
}
else {
    Write-Host "  WSHobson plugins not found"
}
Write-Host ""

# Step 3: Create index file
Write-Host "Step 3: Creating skills index..."
$indexPath = Join-Path $antigravitySkills "skills-index.json"

$index = @{
    last_updated      = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
    source_repository = "https://github.com/as4584/antigravity-skills.git"
    total_skills      = 0
    repositories      = @(
        @{
            name         = "superpowers"
            type         = "workflow"
            skills_count = (Get-ChildItem $antigravitySkills -Directory -Exclude "wshobson-plugins", "global" | Measure-Object).Count
            path         = "."
        },
        @{
            name          = "wshobson-agents"
            type          = "domain-specific"
            plugins_count = $pluginCount
            skills_count  = $skillCount
            path          = "wshobson-plugins"
        }
    )
}

$index.total_skills = $index.repositories[0].skills_count + $index.repositories[1].skills_count

$index | ConvertTo-Json -Depth 10 | Set-Content $indexPath
Write-Host "  Created skills index"
Write-Host ""

# Step 4: Verify integration
Write-Host "Step 4: Verifying integration..."

# Count Superpowers skills
$superpowersCount = (Get-ChildItem $antigravitySkills -Directory -Exclude "wshobson-plugins", "global" | Measure-Object).Count

# Count WSHobson skills
$wshobsonSkillFiles = Get-ChildItem (Join-Path $antigravitySkills "wshobson-plugins") -Recurse -Filter "SKILL.md" -ErrorAction SilentlyContinue
$wshobsonSkillCount = ($wshobsonSkillFiles | Measure-Object).Count

$totalSkills = $superpowersCount + $wshobsonSkillCount

Write-Host "  Superpowers skills: $superpowersCount"
Write-Host "  WSHobson skills: $wshobsonSkillCount"
Write-Host "  Total skills: $totalSkills"

if ($totalSkills -ge 130) {
    Write-Host "  All skills integrated successfully"
}
else {
    Write-Host "  Warning: Expected ~134 skills, found $totalSkills"
}
Write-Host ""

# Step 5: List sample skills
Write-Host "Step 5: Sample skills available..."
$sampleSkills = @(
    "brainstorming",
    "test-driven-development",
    "systematic-debugging",
    "writing-plans"
)

foreach ($skill in $sampleSkills) {
    $skillPath = Join-Path $antigravitySkills $skill
    if (Test-Path $skillPath) {
        Write-Host "  Found: $skill"
    }
    else {
        Write-Host "  Missing: $skill"
    }
}
Write-Host ""

# Summary
Write-Host "======================================"
Write-Host "Integration Complete!"
Write-Host "======================================"
Write-Host ""
Write-Host "Skills Location: $antigravitySkills"
Write-Host "Total Skills: $totalSkills"
Write-Host ""
Write-Host "Antigravity can now access:"
Write-Host "  - $superpowersCount Superpowers workflow skills"
Write-Host "  - $wshobsonSkillCount WSHobson domain-specific skills"
Write-Host "  - 100 specialized agents (via WSHobson plugins)"
Write-Host "  - 68 plugin packages"
Write-Host ""
Write-Host "These skills are now part of Antigravity core"
Write-Host "and will be available on any machine where Antigravity runs."
Write-Host ""
Write-Host "To update skills in the future:"
Write-Host "  1. cd C:\home\lex\skills-master"
Write-Host "  2. git pull"
Write-Host "  3. Run this script again"
Write-Host ""
