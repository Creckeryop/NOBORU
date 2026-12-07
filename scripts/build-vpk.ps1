$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.IO.Compression, System.IO.Compression.FileSystem

$root = (Resolve-Path -LiteralPath (Join-Path $PSScriptRoot '..')).Path
$source = Join-Path $root 'source'
$parsers = Join-Path $root 'parsers'
$output = Join-Path $root 'Noboru.vpk'
$temporary = Join-Path $root ('.noboru-' + [guid]::NewGuid() + '.zip')

$required = @('eboot.bin', 'index.lua', 'main.lua', 'sce_sys/param.sfo',
    'sce_sys/icon0.png', 'assets/libs/json.lua', 'updater/eboot.bin')
foreach ($path in $required) {
    if (-not (Test-Path -LiteralPath (Join-Path $source $path) -PathType Leaf)) {
        throw "Missing Vita package file: $path"
    }
}

$parserFiles = @(Get-ChildItem -LiteralPath $parsers -File -Filter '*.lua' | Sort-Object Name)
if ($parserFiles.Count -eq 0) {
    throw 'No catalogs found in parsers/.'
}

$files = [ordered]@{}
foreach ($file in (Get-ChildItem -LiteralPath $source -File -Recurse | Sort-Object FullName)) {
    $name = $file.FullName.Substring($source.Length + 1).Replace('\', '/')
    $files.Add($name, $file.FullName)
}
foreach ($file in $parserFiles) {
    $files.Add('parsers/' + $file.Name, $file.FullName)
}

try {
    $zip = [IO.Compression.ZipFile]::Open($temporary, [IO.Compression.ZipArchiveMode]::Create)
    try {
        $directories = [System.Collections.Generic.HashSet[string]]::new([StringComparer]::Ordinal)
        foreach ($name in $files.Keys) {
            $parts = $name.Split('/')
            $directory = ''
            for ($index = 0; $index -lt $parts.Length - 1; $index++) {
                $directory += $parts[$index] + '/'
                if ($directories.Add($directory)) {
                    [void]$zip.CreateEntry($directory)
                }
            }
            [void][IO.Compression.ZipFileExtensions]::CreateEntryFromFile(
                $zip, $files[$name], $name, [IO.Compression.CompressionLevel]::Optimal)
        }
        $manifest = $zip.CreateEntry('update-manifest.txt')
        $writer = [IO.StreamWriter]::new($manifest.Open(), [Text.UTF8Encoding]::new($false))
        try {
            $writer.NewLine = "`n"
            foreach ($name in $files.Keys) {
                $writer.WriteLine(("{0}`t{1}" -f (Get-Item -LiteralPath $files[$name]).Length, $name))
            }
        } finally {
            $writer.Dispose()
        }
    } finally {
        $zip.Dispose()
    }

    $zip = [IO.Compression.ZipFile]::OpenRead($temporary)
    try {
        $seenDirectories = [System.Collections.Generic.HashSet[string]]::new([StringComparer]::Ordinal)
        foreach ($entry in $zip.Entries) {
            if ($entry.FullName.EndsWith('/')) {
                [void]$seenDirectories.Add($entry.FullName)
            } else {
                $separator = $entry.FullName.LastIndexOf('/')
                if ($separator -ge 0 -and -not $seenDirectories.Contains($entry.FullName.Substring(0, $separator + 1))) {
                    throw "Vita package directory is missing or out of order: $($entry.FullName)"
                }
            }
        }
        if ($zip.Entries.Count -ne $files.Count + $seenDirectories.Count + 1) { throw 'Incomplete Vita package.' }
        foreach ($name in $files.Keys) {
            $entry = $zip.GetEntry($name)
            if ($null -eq $entry -or $entry.Length -ne (Get-Item -LiteralPath $files[$name]).Length) {
                throw "Invalid Vita package entry: $name"
            }
        }
    } finally {
        $zip.Dispose()
    }

    Move-Item -LiteralPath $temporary -Destination $output -Force
    Write-Output "Built $output ($($files.Count) files)"
} finally {
    if (Test-Path -LiteralPath $temporary) {
        Remove-Item -LiteralPath $temporary
    }
}
