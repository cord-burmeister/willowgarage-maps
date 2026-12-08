<# 
.SYNOPSIS
    Generates content.md index files for folders that contain a latex-metadata*.yaml file.

.PARAMETER RepositoryRoot
    Repository directory to scan. Defaults to the directory containing this script.

.EXAMPLE
    ./GenerateContentIndex.ps1

.EXAMPLE
    ./GenerateContentIndex.ps1 -RepositoryRoot C:\git\m3-book
#>

[CmdletBinding()]
param (
    [string] $RepositoryRoot
)

if ([string]::IsNullOrWhiteSpace($RepositoryRoot)) {
    $RepositoryRoot = if ($PSScriptRoot) {
        $PSScriptRoot
    }
    else {
        (Get-Location).Path
    }
}

$RepositoryRoot = (Resolve-Path -LiteralPath $RepositoryRoot -ErrorAction Stop).Path

function Get-MetadataTitle {
    param (
        [Parameter(Mandatory)]
        [string] $MetadataPath
    )

    $titleLine = Get-Content -LiteralPath $MetadataPath -First 100 |
        Where-Object { $_ -match '^\s*title\s*:\s*(.+?)\s*$' } |
        Select-Object -First 1

    if (-not $titleLine) {
        return [System.IO.Path]::GetFileNameWithoutExtension(
            (Get-Item -LiteralPath $MetadataPath).Directory.Name
        )
    }

    $title = $Matches[1].Trim()
    $title = $title.Trim("'").Trim('"')
    return $title
}

function Convert-ToMarkdownLink {
    param (
        [Parameter(Mandatory)]
        [string] $Text,

        [Parameter(Mandatory)]
        [string] $Path
    )

    $escapedPath = $Path.Replace('\', '/').Replace(' ', '%20')
    return "- [$Text]($escapedPath)"
}

function Get-RelativePath {
    param (
        [Parameter(Mandatory)]
        [string] $FromDirectory,

        [Parameter(Mandatory)]
        [string] $ToPath
    )

    $fromUri = [System.Uri]::new(
        ($FromDirectory.TrimEnd('\', '/') + '\')
    )
    $toUri = [System.Uri]::new($ToPath)

    $relativeUri = $fromUri.MakeRelativeUri($toUri)
    return [Uri]::UnescapeDataString(
        $relativeUri.ToString().Replace('/', '\')
    )
}

$metadataFiles = Get-ChildItem -LiteralPath $RepositoryRoot -Recurse -File -Filter 'latex-metadata*.yaml'
$folderIndexes = @()

foreach ($metadataFile in $metadataFiles) {
    $folder = $metadataFile.Directory
    $title = Get-MetadataTitle -MetadataPath $metadataFile.FullName

    $markdownFiles = Get-ChildItem -LiteralPath $folder.FullName -Recurse -File -Filter '*.md' |
        Where-Object {
            $_.Name -ne 'content.md' 
        } |
        Sort-Object {
            $_.FullName.Substring($folder.FullName.Length).TrimStart('\', '/')
        }

    $lines = @(
        "# $title",
        "",
        "## Content",
        ""
    )

    if ($markdownFiles.Count -eq 0) {
        $lines += "_No Markdown content files found._"
    }
    else {
        foreach ($markdownFile in $markdownFiles) {
            $relativePath = Get-RelativePath -FromDirectory $folder.FullName -ToPath $markdownFile.FullName
            $text = [System.IO.Path]::GetFileNameWithoutExtension($markdownFile.Name)

            $lines += Convert-ToMarkdownLink -Text $text -Path $relativePath
        }
    }

    $contentPath = Join-Path $folder.FullName 'content.md'
    [System.IO.File]::WriteAllText(
        $contentPath,
        (($lines -join "`n") + "`n"),
        [System.Text.UTF8Encoding]::new($false)
    )

    $relativeContentPath = Get-RelativePath -FromDirectory $RepositoryRoot -ToPath $contentPath
    $folderIndexes += [PSCustomObject] @{
        Title = $title
        Path = $relativeContentPath
    }

    Write-Host "Generated $contentPath"
}

$rootLines = @(
    "# Repository Content",
    "",
    "## Books",
    ""
)

if ($folderIndexes.Count -eq 0) {
    $rootLines += "_No latex-metadata*.yaml files found._"
}
else {
    foreach ($folderIndex in ($folderIndexes | Sort-Object Path)) {
        $rootLines += Convert-ToMarkdownLink -Text $folderIndex.Title -Path $folderIndex.Path
    }
}

$rootContentPath = Join-Path $RepositoryRoot 'content.md'
[System.IO.File]::WriteAllText(
    $rootContentPath,
    (($rootLines -join "`n") + "`n"),
    [System.Text.UTF8Encoding]::new($false)
)

Write-Host "Generated $rootContentPath"
