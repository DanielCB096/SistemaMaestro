param(
    [Parameter(Mandatory = $true)][string]$Before,
    [Parameter(Mandatory = $true)][string]$After,
    [Parameter(Mandatory = $true)][string]$Out,
    [string]$BeforeLabel = "ANTES",
    [string]$AfterLabel = "DESPUES",
    [int]$CropX = -1,
    [int]$CropY = -1,
    [int]$CropW = 0,
    [int]$CropH = 0,
    [int]$MaxWidth = 1600
)
$ErrorActionPreference = "Stop"
Add-Type -AssemblyName System.Drawing

function Load-Cropped([string]$path) {
    $image = [System.Drawing.Image]::FromFile($path)
    if ($CropW -gt 0 -and $CropH -gt 0) {
        $x = [Math]::Max(0, $CropX)
        $y = [Math]::Max(0, $CropY)
        $w = [Math]::Min($CropW, $image.Width - $x)
        $h = [Math]::Min($CropH, $image.Height - $y)
        $rect = New-Object System.Drawing.Rectangle $x, $y, $w, $h
        $crop = New-Object System.Drawing.Bitmap $w, $h
        $cg = [System.Drawing.Graphics]::FromImage($crop)
        $cg.DrawImage($image, (New-Object System.Drawing.Rectangle 0, 0, $w, $h), $rect, [System.Drawing.GraphicsUnit]::Pixel)
        $cg.Dispose()
        $image.Dispose()
        return $crop
    }

    return $image
}

$beforeImage = Load-Cropped $Before
$afterImage = Load-Cropped $After

$width = [Math]::Min($MaxWidth, [Math]::Max($beforeImage.Width, $afterImage.Width))
$scaleB = $width / $beforeImage.Width
$scaleA = $width / $afterImage.Width
$heightB = [int]($beforeImage.Height * $scaleB)
$heightA = [int]($afterImage.Height * $scaleA)
$headerH = 40
$gap = 12

$sheetH = $headerH + $heightB + $gap + $headerH + $heightA + $gap
$sheet = New-Object System.Drawing.Bitmap $width, $sheetH
$g = [System.Drawing.Graphics]::FromImage($sheet)
$g.Clear([System.Drawing.Color]::FromArgb(10, 16, 30))
$g.InterpolationMode = [System.Drawing.Drawing2D.InterpolationMode]::HighQualityBicubic

$font = New-Object System.Drawing.Font("Arial", 20, [System.Drawing.FontStyle]::Bold)
$white = [System.Drawing.Brushes]::White
$gold = New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb(255, 210, 63))

$g.DrawString($BeforeLabel, $font, $white, 12, 6)
$g.DrawImage($beforeImage, 0, $headerH, $width, $heightB)

$y = $headerH + $heightB + $gap
$g.DrawString($AfterLabel, $font, $gold, 12, $y)
$g.DrawImage($afterImage, 0, $y + $headerH, $width, $heightA)

$g.Dispose()
$sheet.Save($Out, [System.Drawing.Imaging.ImageFormat]::Png)
$sheet.Dispose()
$beforeImage.Dispose()
$afterImage.Dispose()

Write-Output ("comparison=" + $Out)
