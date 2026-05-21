$enc = New-Object System.Text.UTF8Encoding $false
Get-ChildItem -Recurse -Filter *.html | ForEach-Object {
    $path = $_.FullName
    $content = [System.IO.File]::ReadAllText($path, [System.Text.Encoding]::GetEncoding(1252))
    # If the file was UTF-8 but read as 1252, it will have these sequences.
    # We need to convert it back to UTF-8.
    $bytes = [System.IO.File]::ReadAllBytes($path)
    $utf8Content = [System.Text.Encoding]::UTF8.GetString($bytes)
    [System.IO.File]::WriteAllText($path, $utf8Content, $enc)
}
