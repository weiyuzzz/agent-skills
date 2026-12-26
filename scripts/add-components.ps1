# Install a frontend-components recipe bundle into the current project.
# Usage: .\add-components.ps1 -Recipe <admin|landing|app|learning>
# Detects the package manager from the lockfile. Copy-paste libraries are
# printed as links instead of installed.
param(
    [Parameter(Mandatory = $true)]
    [ValidateSet("admin", "landing", "app", "learning")]
    [string]$Recipe
)

$bundles = @{
    admin    = @{ pkgs = @("sonner", "cmdk", "@tanstack/react-table", "@dnd-kit/core", "@dnd-kit/sortable", "@dnd-kit/utilities", "react-dropzone", "react-day-picker", "@floating-ui/react", "@number-flow/react"); links = @() }
    landing  = @{ pkgs = @("@number-flow/react", "embla-carousel-react", "sonner"); links = @("Magic UI https://github.com/magicuidesign/magicui", "SmoothUI https://github.com/educlopez/smoothui", "lucide-animated https://github.com/pqoqubbw/icons") }
    app      = @{ pkgs = @("sonner", "input-otp", "@number-flow/react", "react-rewards", "embla-carousel-react", "@floating-ui/react"); links = @("interior https://github.com/ddoemonn/interior", "micron https://github.com/webkul/micron", "SpinKit https://github.com/tobiasahlin/SpinKit") }
    learning = @{ pkgs = @("sonner", "@number-flow/react", "react-rewards", "embla-carousel-react", "@floating-ui/react"); links = @("lucide-animated https://github.com/pqoqubbw/icons", "SpinKit https://github.com/tobiasahlin/SpinKit") }
}

if (-not (Test-Path "package.json")) {
    Write-Error "No package.json here - run inside the target project."
    exit 1
}

if (Test-Path "pnpm-lock.yaml") { $pm = @("pnpm", "add") }
elseif (Test-Path "yarn.lock") { $pm = @("yarn", "add") }
elseif ((Test-Path "bun.lockb") -or (Test-Path "bun.lock")) { $pm = @("bun", "add") }
else { $pm = @("npm", "install") }

$pkgs = $bundles[$Recipe].pkgs
Write-Host "Installing recipe '$Recipe' with: $($pm -join ' ') $($pkgs -join ' ')"
& $pm[0] $pm[1..($pm.Count - 1)] $pkgs
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

$links = $bundles[$Recipe].links
if ($links.Count -gt 0) {
    Write-Host ""
    Write-Host "Copy-paste items (copy only what you use):"
    $links | ForEach-Object { Write-Host "  $_" }
}
Write-Host "Done. Theme the components to the project design tokens before shipping."
