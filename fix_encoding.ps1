$filePath = "c:\Users\kaye marnel\Downloads\FINALSYSTEM\app.js"
$content = [System.IO.File]::ReadAllText($filePath, [System.Text.Encoding]::UTF8)
$before = $content.Length

# Map: each mojibake string -> correct Unicode codepoint(s)
# We re-encode: read file as latin1 to get the raw bytes, then fix
$latin1 = [System.Text.Encoding]::GetEncoding("iso-8859-1")
$utf8    = [System.Text.Encoding]::UTF8

# Re-read as latin-1 to get raw bytes back
$raw = [System.IO.File]::ReadAllBytes($filePath)
$asLatin1 = $latin1.GetString($raw)

# Now re-interpret as UTF-8 by converting latin-1 back to bytes then reading as UTF-8
$rawBytes  = $latin1.GetBytes($asLatin1)
$asUtf8    = $utf8.GetString($rawBytes)

# Check if this round-trip produced clean text
$mojibakeCheck = ([regex]::Matches($asUtf8, "â€|Â·|ðŸ|âœ…|âŒ")).Count
Write-Host "Mojibake after round-trip: $mojibakeCheck"
Write-Host "Length before: $($content.Length)  after: $($asUtf8.Length)"
Write-Host "Sample: $($asUtf8.Substring(770, 200))"