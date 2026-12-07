# Recorrido enfocado en el punto de venta, con ritmo rapido (~1.2x).
# Requiere la app abierta con sesion de dueno y ventana maximizada.
$ErrorActionPreference = "Continue"
$code = Get-Content (Join-Path $PSScriptRoot "verificacion-ui.ps1") -Raw
Invoke-Expression $code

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
                $e.GetCurrentPattern([System.Windows.Automation.InvokePattern]::Pattern).Invoke()
                Start-Sleep -Milliseconds $espera
                return $true
            } catch { Start-Sleep -Milliseconds 300 }
        }
        Start-Sleep -Milliseconds 300
    }
    return $false
}

# Inicio
Ir "Inicio" 3500

# Vender: dos productos
Ir "Vender" 2500
Fijar "*busca*" "arroz"
Pulsar "Buscar" 1500
Pulsar "Agregar" 1000
Fijar "*busca*" "leche entera"
Pulsar "Buscar" 1500
Pulsar "Agregar" 1500

# Descuento por producto
Pulsar "%" 1500
Fijar "0" "10" 500
Pulsar "Aplicar" 1800

# Cobro en efectivo con cambio
Pulsar "Cobrar" 2500
Fijar "0.00" "200" 800
Start-Sleep -Milliseconds 1500
Pulsar "Confirmar cobro" 2500
Start-Sleep -Milliseconds 4000
Pulsar "Cerrar" 1200

# Ticket en espera
Fijar "*busca*" "azucar"
Pulsar "Buscar" 1500
Pulsar "Agregar" 1200
Pulsar "Guardar en espera" 1500
Fijar "*blusa*" "Cliente vuelve" 500
Pulsar "Guardar" 1800
Pulsar "En espera" 2200
Pulsar "Cerrar" 1000

# Ventas del dia
Ir "Ventas" 3000

# Caja
Ir "Caja" 3000

# Reportes
Ir "Reportes" 4000

Write-Output "recorrido POS terminado"
