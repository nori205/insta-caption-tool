Add-Type -AssemblyName System.Drawing

function New-RoundedRectPath {
    param($x, $y, $w, $h, $r)
    $path = New-Object System.Drawing.Drawing2D.GraphicsPath
    $path.AddArc($x, $y, $r * 2, $r * 2, 180, 90)
    $path.AddArc($x + $w - $r * 2, $y, $r * 2, $r * 2, 270, 90)
    $path.AddArc($x + $w - $r * 2, $y + $h - $r * 2, $r * 2, $r * 2, 0, 90)
    $path.AddArc($x, $y + $h - $r * 2, $r * 2, $r * 2, 90, 90)
    $path.CloseFigure()
    return $path
}

function New-Icon {
    param([int]$size, [string]$path)

    $bmp = New-Object System.Drawing.Bitmap($size, $size)
    $g = [System.Drawing.Graphics]::FromImage($bmp)
    $g.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::AntiAlias
    $g.TextRenderingHint = [System.Drawing.Text.TextRenderingHint]::AntiAlias
    $g.Clear([System.Drawing.Color]::Transparent)

    $bgColor = [System.Drawing.Color]::FromArgb(255, 43, 35, 32)      # --ink
    $accent  = [System.Drawing.Color]::FromArgb(255, 232, 103, 74)    # --accent
    $cream   = [System.Drawing.Color]::FromArgb(255, 251, 247, 242)   # --bg

    $r = [int]($size * 0.22)
    $bgPath = New-RoundedRectPath 0 0 $size $size $r
    $bgBrush = New-Object System.Drawing.SolidBrush($bgColor)
    $g.FillPath($bgBrush, $bgPath)

    # 背景の丸いアクセント(名刺のスクショ枠っぽさを軽く表現)
    $circleD = [int]($size * 0.62)
    $circleX = [int](($size - $circleD) * 0.5)
    $circleY = [int]($size * 0.20)
    $creamBrush = New-Object System.Drawing.SolidBrush($cream)
    $g.FillEllipse($creamBrush, $circleX, $circleY, $circleD, $circleD)

    # "@" を中央に、アクセントカラーの丸角バッジで重ねる
    [double]$fontSizeD = $size * 0.46
    $font = New-Object System.Drawing.Font -ArgumentList @("Arial", [single]$fontSizeD, [System.Drawing.FontStyle]::Bold, [System.Drawing.GraphicsUnit]::Pixel)
    $accentBrush = New-Object System.Drawing.SolidBrush($accent)

    $text = "@"
    $sf = New-Object System.Drawing.StringFormat
    $sf.Alignment = [System.Drawing.StringAlignment]::Center
    $sf.LineAlignment = [System.Drawing.StringAlignment]::Center

    $cx = $size * 0.5
    $cy = $size * 0.56
    $g.DrawString($text, $font, $accentBrush, (New-Object System.Drawing.PointF($cx, $cy)), $sf)

    $bmp.Save($path, [System.Drawing.Imaging.ImageFormat]::Png)

    $g.Dispose()
    $bmp.Dispose()
    $bgBrush.Dispose()
    $creamBrush.Dispose()
    $accentBrush.Dispose()
    $font.Dispose()
}

New-Icon 192 "C:\Users\Owner\Projects\insta-caption-tool\icon-192.png"
New-Icon 512 "C:\Users\Owner\Projects\insta-caption-tool\icon-512.png"

Write-Host "done"
