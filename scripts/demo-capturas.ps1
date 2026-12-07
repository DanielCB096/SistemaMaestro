# Genera las capturas del recorrido completo de POSale para el documento comercial.
# Requiere: app abierta con sesion de dueno y ventana maximizada.
param(
    [string]$Salida = "C:\proyectos\proyectos\tienda\dist\capturas-posale"
)

$ErrorActionPreference = "Continue"
$code = Get-Content (Join-Path $PSScriptRoot "verificacion-ui.ps1") -Raw
Invoke-Expression $code

Add-Type -AssemblyName System.Drawing
Add-Type @"
using System;
using System.Runtime.InteropServices;
public class Captura {
    [DllImport("user32.dll")] public static extern bool GetClientRect(IntPtr h, out RECT r);
    [DllImport("user32.dll")] public static extern bool ClientToScreen(IntPtr h, ref POINT p);
    public struct RECT { public int L, T, R, B; }
    public struct POINT { public int X, Y; }
}
"@ -ErrorAction SilentlyContinue

New-Item -ItemType Directory -Force $Salida | Out-Null

function Capturar([string]$nombre) {
    $p = Get-Process -Name "SistemaTienda.Maui" -ErrorAction Stop |
        Where-Object { $_.MainWindowHandle -ne 0 } | Select-Object -First 1
    $c = New-Object Captura+RECT
    [Captura]::GetClientRect($p.MainWindowHandle, [ref]$c) | Out-Null
    $pt = New-Object Captura+POINT
    [Captura]::ClientToScreen($p.MainWindowHandle, [ref]$pt) | Out-Null
    $bmp = New-Object System.Drawing.Bitmap(($c.R - $c.L), ($c.B - $c.T))
    $g = [System.Drawing.Graphics]::FromImage($bmp)
    $g.CopyFromScreen($pt.X, $pt.Y, 0, 0, $bmp.Size)
    $bmp.Save((Join-Path $Salida "$nombre.png"), [System.Drawing.Imaging.ImageFormat]::Png)
    $g.Dispose()
    $bmp.Dispose()
    Write-Output "captura: $nombre"
}

function EsperarTab([string]$nombre, [int]$intentos = 20) {
    for ($i = 0; $i -lt $intentos; $i++) {
        $e = Get-UiBy $nombre "TabItem"
        if ($e) { return $e }
        Start-Sleep -Milliseconds 500
    }
    throw "No aparecio la pestana '$nombre'."
}

function Ir([string]$nombre, [int]$espera = 3000) {
    $e = EsperarTab $nombre
    $e.GetCurrentPattern([System.Windows.Automation.SelectionItemPattern]::Pattern).Select()
    Start-Sleep -Milliseconds $espera
}

function Fijar($nombre, $valor) {
    for ($i = 0; $i -lt 10; $i++) {
        $e = Get-UiBy $nombre "Edit"
        if ($e) {
            $e.GetCurrentPattern([System.Windows.Automation.ValuePattern]::Pattern).SetValue($valor)
            Start-Sleep -Milliseconds 700
            return
        }
        Start-Sleep -Milliseconds 400
    }
}

function Pulsar([string]$nombre, [int]$espera = 1500) {
    for ($i = 0; $i -lt 10; $i++) {
        $e = Get-UiBy $nombre "Button"
        if ($e) {
            try {
                $e.GetCurrentPattern([System.Windows.Automation.InvokePattern]::Pattern).Invoke()
                Start-Sleep -Milliseconds $espera
                return
            } catch { Start-Sleep -Milliseconds 400 }
        }
        Start-Sleep -Milliseconds 400
    }
}

# Inicio
Ir "Inicio" 4000
Capturar "01-inicio"

# Venta en curso
Ir "Vender" 3000
Fijar "*busca*" "arroz"
Pulsar "Buscar" 2000
Pulsar "Agregar" 1500
Fijar "*busca*" "leche entera"
Pulsar "Buscar" 2000
Pulsar "Agregar" 2000
Capturar "02-venta-carrito"

# Cobro
Pulsar "Cobrar" 3000
Fijar "0.00" "200"
Start-Sleep -Milliseconds 1500
Capturar "03-cobro-efectivo"

# Ticket
Pulsar "Confirmar cobro" 3500
Capturar "04-ticket"
Pulsar "Cerrar" 1500

# Inventario
Ir "Inventario" 3500
Capturar "05-inventario"
Pulsar "Ver" 3000
Capturar "06-producto-detalle"
Pulsar "Cerrar" 1500

# Importar catalogo: selector y vista previa
try { Pulsar "Importar CSV/Excel" 3000 } catch { }
Capturar "07-importar"
try { Pulsar "Cancelar" 1500 } catch { }

# Ventas
Ir "Ventas" 3500
Capturar "08-ventas"

# Clientes
Ir "Clientes" 3500
Capturar "09-clientes"

# Proveedores
Ir "Proveedores" 3500
Capturar "10-proveedores"

# Gastos
Ir "Gastos" 3500
Capturar "11-gastos"

# Caja
Ir "Caja" 4000
Capturar "12-caja"

# Reportes
Ir "Reportes" 5000
Capturar "13-reportes"

# Ajustes
Ir "Ajustes" 3500
Capturar "14-ajustes"
try {
    $b = Get-UiBy "Cerrar sesión" "Button"
    if ($b) {
        $b.GetCurrentPattern([System.Windows.Automation.ScrollItemPattern]::Pattern).ScrollIntoView()
        Start-Sleep -Milliseconds 2500
    }
} catch { }
Capturar "15-ajustes-respaldo"

Write-Output "listo: $Salida"
