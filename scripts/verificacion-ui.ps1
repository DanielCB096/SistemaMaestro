# Automatizacion de la ventana de POSale en Windows para la verificacion manual.
# Uso: . C:\...\ui.ps1 ; Dump-Ui ; Click-Ui "Entrar" ; Write-Ui "4 a 6 digitos" "1234"
Add-Type -AssemblyName UIAutomationClient
Add-Type -AssemblyName UIAutomationTypes

$script:Auto = [System.Windows.Automation.AutomationElement]
$script:Scope = [System.Windows.Automation.TreeScope]

function Get-UiRoot {
    $p = Get-Process -Name "SistemaTienda.Maui" -ErrorAction SilentlyContinue |
        Where-Object { $_.MainWindowHandle -ne 0 } | Select-Object -First 1
    if (-not $p) { throw "La app no esta abierta." }
    return $script:Auto::FromHandle($p.MainWindowHandle)
}

function Get-UiAll {
    $root = Get-UiRoot
    return $root.FindAll($script:Scope::Descendants, [System.Windows.Automation.Condition]::TrueCondition)
}

function Dump-Ui {
    param([int]$Limite = 80)
    $i = 0
    foreach ($e in Get-UiAll) {
        $n = $e.Current.Name
        if (-not $n) { continue }
        $i++
        if ($i -gt $Limite) { break }
        $tipo = $e.Current.ControlType.ProgrammaticName -replace "ControlType\.", ""
        Write-Output ("[{0}] {1}" -f $tipo, $n)
    }
}

function Get-UiBy($nombre, $tipo) {
    $i = 0
    foreach ($e in Get-UiAll) {
        if ($tipo -and $e.Current.ControlType.ProgrammaticName -ne "ControlType.$tipo") { continue }
        $n = $e.Current.Name
        if ([string]::IsNullOrEmpty($nombre)) { return $e }
        if ($nombre.Contains("*")) { if ($n -like $nombre) { return $e } }
        else { if ($n -eq $nombre) { return $e } }
        $i++
        if ($i -gt 500) { break }
    }
    return $null
}

function Click-Ui {
    param([string]$Nombre, [string]$Tipo = "Button")
    $e = Get-UiBy $Nombre $Tipo
    if (-not $e) { throw "No encontre '$Nombre' ($Tipo)." }
    if ($e.Current.ControlType.ProgrammaticName -eq "ControlType.TabItem") {
        $sel = $e.GetCurrentPattern([System.Windows.Automation.SelectionItemPattern]::Pattern)
        $sel.Select()
    }
    else {
        $patron = $e.GetCurrentPattern([System.Windows.Automation.InvokePattern]::Pattern)
        $patron.Invoke()
    }
    Start-Sleep -Milliseconds 900
}

function Write-Ui {
    param([string]$Placeholder = "", [Parameter(Mandatory = $true)][string]$Valor)
    $e = Get-UiBy $Placeholder "Edit"
    if (-not $e) { throw "No encontre el campo '$Placeholder'." }
    $patron = $e.GetCurrentPattern([System.Windows.Automation.ValuePattern]::Pattern)
    $patron.SetValue($Valor)
    Start-Sleep -Milliseconds 300
}

function Type-Ui {
    param([string]$Placeholder = "", [Parameter(Mandatory = $true)][string]$Valor)
    $e = Get-UiBy $Placeholder "Edit"
    if (-not $e) { throw "No encontre el campo '$Placeholder'." }
    $e.SetFocus()
    Start-Sleep -Milliseconds 300
    Add-Type -AssemblyName System.Windows.Forms
    [System.Windows.Forms.SendKeys]::SendWait("^a")
    Start-Sleep -Milliseconds 200
    [System.Windows.Forms.SendKeys]::SendWait($Valor)
    Start-Sleep -Milliseconds 500
}

function Click-UiCentro {
    param([Parameter(Mandatory = $true)]$Elemento)
    Add-Type @"
using System;
using System.Runtime.InteropServices;
public class Raton {
    [DllImport("user32.dll")] public static extern bool SetCursorPos(int x, int y);
    [DllImport("user32.dll")] public static extern void mouse_event(uint f, uint dx, uint dy, uint d, int e);
}
"@ -ErrorAction SilentlyContinue
    $r = $Elemento.Current.BoundingRectangle
    if ($r.Width -le 0) {
        try { $Elemento.GetCurrentPattern([System.Windows.Automation.ScrollItemPattern]::Pattern).ScrollIntoView(); Start-Sleep -Milliseconds 700 } catch { }
        $r = $Elemento.Current.BoundingRectangle
    }
    if ($r.Width -le 0) { throw "El elemento no tiene area visible." }
    $x = [int]($r.X + $r.Width / 2)
    $y = [int]($r.Y + $r.Height / 2)
    [Raton]::SetCursorPos($x, $y) | Out-Null
    Start-Sleep -Milliseconds 200
    [Raton]::mouse_event(0x0002, 0, 0, 0, 0)
    [Raton]::mouse_event(0x0004, 0, 0, 0, 0)
    Start-Sleep -Milliseconds 900
}

function Get-UiPorTexto {
    param([Parameter(Mandatory = $true)][string]$Texto)
    foreach ($e in Get-UiAll) {
        if ($e.Current.Name -like $Texto) { return $e }
    }
    return $null
}

function Get-UiTexto {
    $partes = foreach ($e in Get-UiAll) {
        $n = $e.Current.Name
        if ($n -and $e.Current.ControlType.ProgrammaticName -eq "ControlType.Text") { $n }
    }
    return $partes
}
