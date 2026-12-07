# Graba el recorrido del punto de venta manteniendo POSale al frente y encima,
# para que la captura de pantalla no tome otras ventanas.
param(
    [string]$Salida = "C:\proyectos\proyectos\tienda\dist\presentacion-1.0.1\POSale-demo-1.0.1-v2.mp4",
    [int]$Segundos = 200
)

$ErrorActionPreference = "Continue"
$code = Get-Content (Join-Path $PSScriptRoot "verificacion-ui.ps1") -Raw
Invoke-Expression $code

Add-Type @"
using System;
using System.Runtime.InteropServices;
public class Ventana {
    [DllImport("user32.dll")] public static extern bool SetForegroundWindow(IntPtr h);
    [DllImport("user32.dll")] public static extern bool ShowWindow(IntPtr h, int c);
    [DllImport("user32.dll")] public static extern bool SetWindowPos(IntPtr h, IntPtr after, int x, int y, int cx, int cy, uint flags);
}
"@ -ErrorAction SilentlyContinue

$TOP = [IntPtr](-1)
$NO_MOVER = 0x0001 -bor 0x0002 -bor 0x0040

function TraerAlFrente([switch]$Quitar) {
    $p = Get-Process -Name "SistemaTienda.Maui" -ErrorAction Stop |
        Where-Object { $_.MainWindowHandle -ne 0 } | Select-Object -First 1
    $h = $p.MainWindowHandle
    [Ventana]::ShowWindow($h, 3) | Out-Null
    $despues = if ($Quitar) { [IntPtr](-2) } else { $TOP }
    [Ventana]::SetWindowPos($h, $despues, 0, 0, 0, 0, $NO_MOVER) | Out-Null
    [Ventana]::SetForegroundWindow($h) | Out-Null
}

function EsperarTab([string]$nombre, [int]$intentos = 20) {
    for ($i = 0; $i -lt $intentos; $i++) {
        $e = Get-UiBy $nombre "TabItem"
        if ($e) { return $e }
        Start-Sleep -Milliseconds 400
    }
    throw "No aparecio la pestana '$nombre'."
}

function Ir([string]$nombre, [int]$espera = 2500) {
    $e = EsperarTab $nombre
    TraerAlFrente
    $e.GetCurrentPattern([System.Windows.Automation.SelectionItemPattern]::Pattern).Select()
    Start-Sleep -Milliseconds $espera
}

function Fijar($nombre, $valor, [int]$espera = 400) {
    for ($i = 0; $i -lt 10; $i++) {
        $e = Get-UiBy $nombre "Edit"
        if ($e) {
            $e.GetCurrentPattern([System.Windows.Automation.ValuePattern]::Pattern).SetValue($valor)
            Start-Sleep -Milliseconds $espera
            return
        }
        Start-Sleep -Milliseconds 300
    }
}

function Pulsar([string]$nombre, [int]$espera = 1200) {
    for ($i = 0; $i -lt 8; $i++) {
        $e = Get-UiBy $nombre "Button"
        if ($e) {
            try {
                TraerAlFrente
                $e.GetCurrentPattern([System.Windows.Automation.InvokePattern]::Pattern).Invoke()
                Start-Sleep -Milliseconds $espera
                return
            } catch { Start-Sleep -Milliseconds 300 }
        }
        Start-Sleep -Milliseconds 300
    }
}

TraerAlFrente
Start-Sleep -Milliseconds 800

$ff = (Get-Command ffmpeg).Source
if (Test-Path $Salida) { Remove-Item $Salida -Force }
$argumentos = @("-y", "-f", "gdigrab", "-framerate", "20", "-i", "desktop",
    "-t", "$Segundos", "-c:v", "libx264", "-preset", "veryfast", "-crf", "26",
    "-pix_fmt", "yuv420p", $Salida)
$grabador = Start-Process -FilePath $ff -ArgumentList $argumentos -PassThru -WindowStyle Hidden
Write-Output ("grabando en " + $Salida)

Start-Sleep -Seconds 2

# Inicio
Ir "Inicio" 4000

# Venta completa en el punto de venta
Ir "Vender" 3000
Fijar "*busca*" "arroz"
Pulsar "Buscar" 1500
Pulsar "Agregar" 1000
Fijar "*busca*" "leche entera"
Pulsar "Buscar" 1500
Pulsar "Agregar" 1500
Pulsar "Cobrar" 2500
Fijar "0.00" "200" 800
Start-Sleep -Milliseconds 1500
Pulsar "Confirmar cobro" 2500
Start-Sleep -Milliseconds 4000
Pulsar "Cerrar" 1200

# Inventario y resto de modulos
Ir "Inventario" 3500
Pulsar "Ver" 2500
Pulsar "Cerrar" 1200
Ir "Ventas" 3000
Ir "Clientes" 3000
Ir "Proveedores" 3000
Ir "Gastos" 3000
Ir "Caja" 3500
Ir "Reportes" 4000
Ir "Ajustes" 3000
try {
    $b = Get-UiBy "Cerrar sesión" "Button"
    if ($b) {
        $b.GetCurrentPattern([System.Windows.Automation.ScrollItemPattern]::Pattern).ScrollIntoView()
        Start-Sleep -Milliseconds 3000
    }
} catch { }

# Deja la ventana como estaba
TraerAlFrente -Quitar
while (Get-Process -Id $grabador.Id -ErrorAction SilentlyContinue) { Start-Sleep -Seconds 2 }
Write-Output "grabacion terminada"

