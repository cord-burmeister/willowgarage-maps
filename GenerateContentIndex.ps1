<# 
.SYNOPSIS
    Generates content.md index files for metadata roots and each nested folder level.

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

function Write-FolderContentIndex {
    param (
        [Parameter(Mandatory)]
        [string] $FolderPath,

        [Parameter(Mandatory)]
        [string] $Title
    )

    $subfolders = Get-ChildItem -LiteralPath $FolderPath -Directory |
        Sort-Object Name

    $files = Get-ChildItem -LiteralPath $FolderPath -File |
        Where-Object { $_.Name -ne 'content.md' } |
        Sort-Object Name

    $lines = @(
        "# $Title",
        "",
        "## Subfolders",
        ""
    )

    if ($subfolders.Count -eq 0) {
        $lines += "_No subfolders found._"
    }
    else {
        foreach ($subfolder in $subfolders) {
            $subfolderContentPath = Join-Path $subfolder.FullName 'content.md'
            $relativePath = Get-RelativePath -FromDirectory $FolderPath -ToPath $subfolderContentPath
            $lines += Convert-ToMarkdownLink -Text $subfolder.Name -Path $relativePath
        }
    }

    $lines += @(
        "",
        "## Files",
        ""
    )

    if ($files.Count -eq 0) {
        $lines += "_No files found._"
    }
    else {
        foreach ($file in $files) {
            $relativePath = Get-RelativePath -FromDirectory $FolderPath -ToPath $file.FullName
            $lines += Convert-ToMarkdownLink -Text $file.Name -Path $relativePath
        }
    }

    $contentPath = Join-Path $FolderPath '.content.md'
    [System.IO.File]::WriteAllText(
        $contentPath,
        (($lines -join "`n") + "`n"),
        [System.Text.UTF8Encoding]::new($false)
    )

    Write-Host "Generated $contentPath"
}

$metadataFiles = Get-ChildItem -LiteralPath $RepositoryRoot -Recurse -File -Filter 'latex-metadata*.yaml'
$folderIndexes = @()

foreach ($metadataRoot in ($metadataFiles | Group-Object DirectoryName)) {
    $folder = Get-Item -LiteralPath $metadataRoot.Name
    $primaryMetadataFile = $metadataRoot.Group | Sort-Object FullName | Select-Object -First 1
    $title = Get-MetadataTitle -MetadataPath $primaryMetadataFile.FullName

    $allFolders = @($folder) + (
        Get-ChildItem -LiteralPath $folder.FullName -Recurse -Directory |
            Sort-Object {
                $_.FullName.Substring($folder.FullName.Length).TrimStart('\', '/')
            }
    )

    foreach ($currentFolder in $allFolders) {
        $folderTitle = if ($currentFolder.FullName -eq $folder.FullName) {
            $title
        }
        else {
            $currentFolder.Name
        }

        Write-FolderContentIndex -FolderPath $currentFolder.FullName -Title $folderTitle
    }

    $contentPath = Join-Path $folder.FullName '.content.md'

    $relativeContentPath = Get-RelativePath -FromDirectory $RepositoryRoot -ToPath $contentPath
    $folderIndexes += [PSCustomObject] @{
        Title = $title
        Path = $relativeContentPath
    }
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

$rootContentPath = Join-Path $RepositoryRoot '.content.md'
[System.IO.File]::WriteAllText(
    $rootContentPath,
    (($rootLines -join "`n") + "`n"),
    [System.Text.UTF8Encoding]::new($false)
)

Write-Host "Generated $rootContentPath"
