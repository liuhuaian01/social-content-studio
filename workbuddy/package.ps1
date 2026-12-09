$ErrorActionPreference = 'Stop'

$root = (Resolve-Path (Join-Path $PSScriptRoot '..')).Path
$version = (Get-Content -LiteralPath (Join-Path $root 'VERSION')).Trim()
$skillName = 'social-content-studio-liuhuaian'
$dist = Join-Path $root 'dist-workbuddy'
$stage = Join-Path $dist 'social-content-studio'
$refs = Join-Path $stage 'references'
$zip = Join-Path $dist "$skillName-v$version-workbuddy.zip"

if (Test-Path -LiteralPath $stage) {
    Remove-Item -LiteralPath $stage -Recurse -Force
}
New-Item -ItemType Directory -Path $refs -Force | Out-Null

# templates/ 保持为二级目录；其余 Markdown 全部拍平放进 references/
Copy-Item -LiteralPath (Join-Path $root 'templates') -Destination $stage -Recurse -Force

$linkMap = @{}
$items = @()
$allFiles = Get-ChildItem -LiteralPath $root -Recurse -File
foreach ($file in $allFiles) {
    if ($file.Extension -ne '.md') { continue }
    $relative = $file.FullName.Substring($root.Length).TrimStart('\', '/').Replace('\', '/')
    if ($relative -eq 'SKILL.md' -or $relative -eq 'VERSION') { continue }
    if ($relative.StartsWith('templates/')) { continue }
    if ($relative.StartsWith('workbuddy/') -or $relative.StartsWith('dist-workbuddy/')) { continue }
    if ($relative.StartsWith('agents/') -or $relative.StartsWith('assets/')) { continue }

    $flat = $relative -replace '/', '--'
    $linkMap[$relative] = $flat
    $items += [pscustomobject]@{ Source = $file.FullName; Rel = $relative; Flat = $flat }
}

function Convert-Links {
    param([string]$Text)
    return [regex]::Replace($Text, '\]\(([^)]+)\)', {
        param($match)
        $target = $match.Groups[1].Value.Trim()
        if ($target -match '^(https?:|mailto:|#|@)') {
            return $match.Value
        }
        $clean = $target -replace '#.*$', ''
        if ($clean -eq 'SKILL.md' -or $clean -eq '../SKILL.md') {
            return '](@references/SKILL.md)'
        }
        if ($clean.EndsWith('/')) {
            $candidate = $clean + 'README.md'
            if ($linkMap.ContainsKey($candidate)) {
                return '](@references/' + $linkMap[$candidate] + ')'
            }
            return $match.Value
        }
        if ($linkMap.ContainsKey($clean)) {
            return '](@references/' + $linkMap[$clean] + ')'
        }
        return $match.Value
    })
}

foreach ($item in $items) {
    Copy-Item -LiteralPath $item.Source -Destination (Join-Path $refs $item.Flat) -Force
}

$sourceSkill = Get-Content -Raw -LiteralPath (Join-Path $root 'SKILL.md')
$m = [regex]::Match($sourceSkill, '(?s)^---\r?\n.*?\r?\n---\r?\n(.*)$')
if (-not $m.Success) {
    throw 'Unable to locate SKILL.md frontmatter'
}
$body = Convert-Links $m.Groups[1].Value

$frontmatter = @"
---
name: $skillName
display_name: 社交媒体内容创作
display_name_en: Social Content Studio
description: 面向品牌与产品团队的社交媒体内容创作 Skill，覆盖文案、口播、脚本、分镜、制作脚本和平台适配。
description_zh: 专业的社交媒体内容创作 Skill：不同行业、不同内容类型、不同创作场景，一个 Skill 搞定。
description_en: A professional social media content creation skill covering copywriting, voiceover, scripts, storyboards, production notes, and platform adaptation.
examples_zh:
  - "帮我写一条抖音产品种草口播稿"
  - "为这个品牌写五条系列选题"
  - "把这套产品设计理念写成解析口播"
examples_en:
  - "Write a short product seeding script for Douyin"
  - "Create five topic ideas for this brand"
  - "Turn this design concept into an analysis voiceover"
version: $version
author: 刘淮安
---
$body
"@

$utf8NoBom = New-Object System.Text.UTF8Encoding($false)
$stageSkill = Join-Path $stage 'SKILL.md'
[System.IO.File]::WriteAllText($stageSkill, $frontmatter, $utf8NoBom)
Copy-Item -LiteralPath $stageSkill -Destination (Join-Path $refs 'SKILL.md') -Force

if (Test-Path -LiteralPath $zip) {
    Remove-Item -LiteralPath $zip -Force
}
Compress-Archive -Path (Join-Path $stage '*') -DestinationPath $zip -Force

Write-Output $zip
