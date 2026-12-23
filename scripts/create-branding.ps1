$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.Drawing
New-Item -ItemType Directory -Force -Path assets | Out-Null
function New-GradientBitmap([int]$w,[int]$h,[string]$path,[bool]$sidebar) {
  $bmp = New-Object System.Drawing.Bitmap($w,$h)
  $g = [System.Drawing.Graphics]::FromImage($bmp)
  $g.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::AntiAlias
  $rect = New-Object System.Drawing.Rectangle(0,0,$w,$h)
  $brush = New-Object System.Drawing.Drawing2D.LinearGradientBrush($rect,[System.Drawing.Color]::FromArgb(13,16,34),[System.Drawing.Color]::FromArgb(63,39,120),45)
  $g.FillRectangle($brush,$rect)
  $white = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::White)
  $purple = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(196,181,253))
  $font = New-Object System.Drawing.Font('Segoe UI',$(if($sidebar){24}else{16}),[System.Drawing.FontStyle]::Bold)
  if($sidebar) {
    $g.FillEllipse($purple,32,28,100,100)
    $f = New-Object System.Drawing.Font('Segoe UI',35,[System.Drawing.FontStyle]::Bold)
    $g.DrawString('E',$f,$white,58,48)
    $g.DrawString('EON DCS',$font,$white,22,150)
    $small = New-Object System.Drawing.Font('Segoe UI',11,[System.Drawing.FontStyle]::Regular)
    $g.DrawString('CONTROL STATION',$small,$purple,24,190)
    $g.DrawString('Bring your railroad to life.',$small,$white,24,238)
    $f.Dispose(); $small.Dispose()
  } else {
    $g.FillEllipse($purple,12,10,36,36)
    $f = New-Object System.Drawing.Font('Segoe UI',18,[System.Drawing.FontStyle]::Bold)
    $g.DrawString('E',$f,$white,20,13)
    $g.DrawString('EON DCS CONTROL',$font,$white,60,15)
    $f.Dispose()
  }
  $bmp.Save($path,[System.Drawing.Imaging.ImageFormat]::Bmp)
  $font.Dispose(); $white.Dispose(); $purple.Dispose(); $brush.Dispose(); $g.Dispose(); $bmp.Dispose()
}
New-GradientBitmap 150 57 'assets/installer-header.bmp' $false
New-GradientBitmap 164 314 'assets/installer-sidebar.bmp' $true
# Create a Windows .ico from a clean, scalable EON mark.
$bmp = New-Object System.Drawing.Bitmap(256,256)
$g = [System.Drawing.Graphics]::FromImage($bmp)
$g.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::AntiAlias
$g.Clear([System.Drawing.Color]::FromArgb(8,11,19))
$bg = New-Object System.Drawing.Drawing2D.LinearGradientBrush((New-Object System.Drawing.Rectangle(0,0,256,256)),[System.Drawing.Color]::FromArgb(139,92,246),[System.Drawing.Color]::FromArgb(49,46,129),45)
$g.FillRoundedRectangle
$g.FillRectangle($bg,8,8,240,240)
$pen = New-Object System.Drawing.Pen([System.Drawing.Color]::FromArgb(196,181,253),5)
$g.DrawRectangle($pen,8,8,240,240)
$font = New-Object System.Drawing.Font('Segoe UI',116,[System.Drawing.FontStyle]::Bold,[System.Drawing.GraphicsUnit]::Pixel)
$sf = New-Object System.Drawing.StringFormat
$sf.Alignment = [System.Drawing.StringAlignment]::Center
$sf.LineAlignment = [System.Drawing.StringAlignment]::Center
$g.DrawString('E',$font,[System.Drawing.Brushes]::White,(New-Object System.Drawing.RectangleF(0,0,256,256)),$sf)
$h = [System.Drawing.Icon]::FromHandle($bmp.GetHicon())
$stream = [System.IO.File]::Create('assets/eon-icon.ico')
$h.Save($stream); $stream.Dispose()
$h.Dispose(); $sf.Dispose(); $font.Dispose(); $pen.Dispose(); $bg.Dispose(); $g.Dispose(); $bmp.Dispose()
