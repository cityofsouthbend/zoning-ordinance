$port = if ($env:PORT) { $env:PORT } else { "3001" }
$root = 'C:\Users\cnorman\zoning-html'
$logFile = 'C:\Users\cnorman\zoning-html\serve.log'
"[$(Get-Date -Format 'HH:mm:ss')] starting, port=$port root=$root" | Out-File -FilePath $logFile -Append -Encoding utf8

try {
  $listener = New-Object System.Net.HttpListener
  $listener.Prefixes.Add("http://localhost:${port}/")
  $listener.Start()
  "[$(Get-Date -Format 'HH:mm:ss')] bound http://localhost:${port}" | Out-File -FilePath $logFile -Append -Encoding utf8
  Write-Host "Zoning HTML server running on http://localhost:${port}"
} catch {
  "[$(Get-Date -Format 'HH:mm:ss')] BIND FAILED: $($_.Exception.Message)" | Out-File -FilePath $logFile -Append -Encoding utf8
  Write-Error $_.Exception.Message
  exit 1
}

$mime = @{
  '.html' = 'text/html; charset=utf-8'
  '.htm'  = 'text/html; charset=utf-8'
  '.css'  = 'text/css; charset=utf-8'
  '.js'   = 'application/javascript; charset=utf-8'
  '.png'  = 'image/png'
  '.jpg'  = 'image/jpeg'
  '.jpeg' = 'image/jpeg'
  '.svg'  = 'image/svg+xml'
  '.gif'  = 'image/gif'
  '.ico'  = 'image/x-icon'
  '.pdf'  = 'application/pdf'
  '.md'   = 'text/plain; charset=utf-8'
  '.txt'  = 'text/plain; charset=utf-8'
}

while($listener.IsListening) {
  try {
    $ctx = $listener.GetContext()
  } catch {
    "[$(Get-Date -Format 'HH:mm:ss')] GetContext error: $($_.Exception.Message)" | Out-File -FilePath $logFile -Append -Encoding utf8
    continue
  }
  try {
    $localPath = $ctx.Request.Url.LocalPath.TrimStart('/')
    if(-not $localPath) { $localPath = 'index.html' }
    $file = Join-Path $root $localPath
    "[$(Get-Date -Format 'HH:mm:ss')] $($ctx.Request.HttpMethod) /$localPath" | Out-File -FilePath $logFile -Append -Encoding utf8
    if(Test-Path $file -PathType Leaf) {
      $bytes = [System.IO.File]::ReadAllBytes($file)
      $ext = [System.IO.Path]::GetExtension($file).ToLower()
      $ctype = if ($mime.ContainsKey($ext)) { $mime[$ext] } else { 'application/octet-stream' }
      $ctx.Response.ContentType = $ctype
      $ctx.Response.ContentLength64 = $bytes.Length
      if ($ctx.Request.HttpMethod -ne 'HEAD') {
        $ctx.Response.OutputStream.Write($bytes, 0, $bytes.Length)
      }
    } else {
      $ctx.Response.StatusCode = 404
    }
  } catch {
    "[$(Get-Date -Format 'HH:mm:ss')] handler error: $($_.Exception.Message)" | Out-File -FilePath $logFile -Append -Encoding utf8
    try { $ctx.Response.StatusCode = 500 } catch {}
  } finally {
    try { $ctx.Response.Close() } catch {}
  }
}
