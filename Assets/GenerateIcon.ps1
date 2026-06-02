Add-Type -AssemblyName System.Drawing

$size = 64
$bitmap = New-Object System.Drawing.Bitmap $size, $size, ([System.Drawing.Imaging.PixelFormat]::Format32bppArgb)
$graphics = [System.Drawing.Graphics]::FromImage($bitmap)
$graphics.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::AntiAlias
$graphics.Clear([System.Drawing.Color]::Transparent)

$background = New-Object System.Drawing.Drawing2D.LinearGradientBrush(
    (New-Object System.Drawing.Rectangle 0, 0, $size, $size),
    [System.Drawing.Color]::FromArgb(255, 16, 91, 122),
    [System.Drawing.Color]::FromArgb(255, 28, 143, 99),
    35
)
$graphics.FillEllipse($background, 2, 2, $size - 4, $size - 4)

$border = New-Object System.Drawing.Pen ([System.Drawing.Color]::FromArgb(238, 255, 255, 255)), 3
$graphics.DrawEllipse($border, 3, 3, $size - 7, $size - 7)

$shield = New-Object System.Drawing.Drawing2D.GraphicsPath
$shield.AddLine(32, 12, 49, 20)
$shield.AddLine(49, 20, 45, 40)
$shield.AddBezier(45, 40, 42, 50, 36, 55, 32, 58)
$shield.AddBezier(32, 58, 28, 55, 22, 50, 19, 40)
$shield.AddLine(19, 40, 15, 20)
$shield.CloseFigure()

$shieldBrush = New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb(247, 255, 255, 255))
$graphics.FillPath($shieldBrush, $shield)

$check = New-Object System.Drawing.Pen ([System.Drawing.Color]::FromArgb(255, 18, 112, 92)), 5
$check.StartCap = [System.Drawing.Drawing2D.LineCap]::Round
$check.EndCap = [System.Drawing.Drawing2D.LineCap]::Round
$graphics.DrawLine($check, 24, 35, 30, 42)
$graphics.DrawLine($check, 30, 42, 43, 27)

$handle = $bitmap.GetHicon()
$icon = [System.Drawing.Icon]::FromHandle($handle)
$iconPath = Join-Path $PSScriptRoot 'SecureBootInspector.ico'
$stream = [System.IO.File]::Create($iconPath)
try {
    $icon.Save($stream)
}
finally {
    $stream.Dispose()
    $icon.Dispose()
    $check.Dispose()
    $shieldBrush.Dispose()
    $shield.Dispose()
    $border.Dispose()
    $background.Dispose()
    $graphics.Dispose()
    $bitmap.Dispose()
}

Write-Host "Created $iconPath"
