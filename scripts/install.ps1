<#
.SYNOPSIS
  Universal Windows installer for Glass Deck Studio across Claude Code,
  Google Antigravity / Gemini, OpenAI Codex, and Cursor.
.EXAMPLE
  .\scripts\install.ps1
  .\scripts\install.ps1 -Target claude
  .\scripts\install.ps1 -Target all -Scope project -ProjectDir "C:\path\to\repo"
#>
[CmdletBinding()]
param(
  [ValidateSet('all', 'antigravity', 'claude', 'codex', 'cursor')]
  [string]$Target = 'all',

  [ValidateSet('user', 'project')]
  [string]$Scope = 'user',

  [string]$ProjectDir = (Get-Location).Path
)

$ErrorActionPreference = 'Stop'
$RepoRoot = Split-Path -Parent (Split-Path -Parent $MyInvocation.MyCommand.Path)
$HomeDir  = $env:USERPROFILE

function Copy-SkillPayload {
  param([string]$DestDir, [string]$Label)
  New-Item -ItemType Directory -Force -Path "$DestDir\references" | Out-Null
  Copy-Item "$RepoRoot\SKILL.md" -Destination "$DestDir\SKILL.md" -Force
  Copy-Item "$RepoRoot\references\*" -Destination "$DestDir\references\" -Recurse -Force
  Write-Host "  [OK] $Label -> $DestDir" -ForegroundColor Cyan
}

Write-Host "`n=== Glass Deck Studio Installer ($Target / $Scope) ===" -ForegroundColor White

if ($Scope -eq 'project') {
  $base = $ProjectDir
  if ($Target -in @('all', 'antigravity', 'codex')) {
    Copy-SkillPayload -DestDir "$base\.agents\skills\glass-deck-studio" -Label "Antigravity / Codex / Open Agent Skill"
  }
  if ($Target -in @('all', 'claude')) {
    Copy-SkillPayload -DestDir "$base\.claude\skills\glass-deck-studio" -Label "Claude Code Skill"
    New-Item -ItemType Directory -Force -Path "$base\.claude\agents" | Out-Null
    Copy-Item "$RepoRoot\adapters\claude-code\glass-deck-studio.md" -Destination "$base\.claude\agents\glass-deck-studio.md" -Force
    Write-Host "  [OK] Claude Code Agent -> $base\.claude\agents\glass-deck-studio.md" -ForegroundColor Cyan
  }
  if ($Target -in @('all', 'cursor')) {
    New-Item -ItemType Directory -Force -Path "$base\.cursor\rules" | Out-Null
    Copy-Item "$RepoRoot\adapters\cursor\glass-deck-studio.mdc" -Destination "$base\.cursor\rules\glass-deck-studio.mdc" -Force
    Write-Host "  [OK] Cursor Rule -> $base\.cursor\rules\glass-deck-studio.mdc" -ForegroundColor Cyan
  }
} else {
  if ($Target -in @('all', 'antigravity')) {
    Copy-SkillPayload -DestDir "$HomeDir\.gemini\config\skills\glass-deck-studio" -Label "Antigravity / Gemini Global Skill"
  }
  if ($Target -in @('all', 'codex')) {
    Copy-SkillPayload -DestDir "$HomeDir\.agents\skills\glass-deck-studio" -Label "OpenAI Codex / Universal .agents Skill"
  }
  if ($Target -in @('all', 'claude')) {
    Copy-SkillPayload -DestDir "$HomeDir\.claude\skills\glass-deck-studio" -Label "Claude Code Global Skill"
    New-Item -ItemType Directory -Force -Path "$HomeDir\.claude\agents" | Out-Null
    Copy-Item "$RepoRoot\adapters\claude-code\glass-deck-studio.md" -Destination "$HomeDir\.claude\agents\glass-deck-studio.md" -Force
    Write-Host "  [OK] Claude Code Global Agent -> $HomeDir\.claude\agents\glass-deck-studio.md" -ForegroundColor Cyan
  }
  if ($Target -in @('all', 'cursor')) {
    Write-Host "  [TIP] Cursor rules are project-scoped: run with -Scope project inside your repo to install .cursor\rules\glass-deck-studio.mdc" -ForegroundColor Yellow
  }
}

Write-Host "`nDone! Try asking your AI agent: 'Use glass-deck-studio to build a presentation about ...'`n" -ForegroundColor Green
