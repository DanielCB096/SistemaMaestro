# Recorrido guiado por POSale para grabar el video de demostracion.
# Requiere la app abierta con sesion de dueno. No modifica datos de tienda reales.
param(
    [int]$Pausa = 1
)

$ErrorActionPreference = "Continue"
$code = Get-Content (Join-Path $PSScriptRoot "verificacion-ui.ps1") -Raw
Invoke-Expression $code

function EsperarTab([string]$nombre, [int]$intentos = 20) {
    for ($i = 0; $i -lt $intentos; $i++) {
        $e = Get-UiBy $nombre "TabItem"
        if ($e) { return $e }
        Start-Sleep -Milliseconds 500
    }
    throw "No aparecio la pestana '$nombre'."
}

function Ir([string]$nombre, [int]$espera = 4000) {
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
    throw "Sin campo '$nombre'"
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

# 1. Panel del dia
Ir "Inicio" 6000

# 2. Venta: buscar, agregar dos productos
Ir "Vender" 4000
Fijar "*busca*" "arroz"
Pulsar "Buscar" 2500
Pulsar "Agregar" 2000
Fijar "*busca*" "leche entera"
Pulsar "Buscar" 2500
Pulsar "Agregar" 2000
Start-Sleep -Milliseconds 2500

# 3. Cobro en efectivo con cambio
Pulsar "Cobrar" 4000
Fijar "0.00" "200"
Start-Sleep -Milliseconds 3000
Pulsar "Confirmar cobro" 4000

# 4. Ticket con QR
Start-Sleep -Milliseconds 5000
Pulsar "Cerrar" 2000

# 5. Inventario
Ir "Inventario" 5000
Pulsar "Ver" 4000
Start-Sleep -Milliseconds 3000
Pulsar "Cerrar" 2000

# 6. Ventas del dia y rango
Ir "Ventas" 5000

# 7. Clientes
Ir "Clientes" 5000

# 8. Proveedores
Ir "Proveedores" 5000

# 9. Gastos
Ir "Gastos" 5000

# 10. Caja
Ir "Caja" 6000

# 11. Reportes
Ir "Reportes" 7000

# 12. Ajustes: respaldo, licencia y usuarios
Ir "Ajustes" 5000
try {
    $b = Get-UiBy "Cerrar sesión" "Button"
    if ($b) {
        $b.GetCurrentPattern([System.Windows.Automation.ScrollItemPattern]::Pattern).ScrollIntoView()
        Start-Sleep -Milliseconds 5000
    }
} catch { }

Write-Output "recorrido terminado"
