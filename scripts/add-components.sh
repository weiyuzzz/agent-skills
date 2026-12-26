#!/usr/bin/env bash
# Install a frontend-components recipe bundle into the current project.
# Usage: bash add-components.sh <admin|landing|app|learning>
# Detects the package manager from the lockfile. Copy-paste libraries are
# printed as links instead of installed.
set -euo pipefail

recipe="${1:-}"
case "$recipe" in
  admin)    pkgs=(sonner cmdk @tanstack/react-table @dnd-kit/core @dnd-kit/sortable @dnd-kit/utilities react-dropzone react-day-picker @floating-ui/react @number-flow/react); links=() ;;
  landing)  pkgs=(@number-flow/react embla-carousel-react sonner); links=("Magic UI https://github.com/magicuidesign/magicui" "SmoothUI https://github.com/educlopez/smoothui" "lucide-animated https://github.com/pqoqubbw/icons") ;;
  app)      pkgs=(sonner input-otp @number-flow/react react-rewards embla-carousel-react @floating-ui/react); links=("interior https://github.com/ddoemonn/interior" "micron https://github.com/webkul/micron" "SpinKit https://github.com/tobiasahlin/SpinKit") ;;
  learning) pkgs=(sonner @number-flow/react react-rewards embla-carousel-react @floating-ui/react); links=("lucide-animated https://github.com/pqoqubbw/icons" "SpinKit https://github.com/tobiasahlin/SpinKit") ;;
  *) echo "Usage: $0 <admin|landing|app|learning>" >&2; exit 1 ;;
esac

if [[ ! -f package.json ]]; then
  echo "No package.json here — run inside the target project." >&2; exit 1
fi

if   [[ -f pnpm-lock.yaml ]]; then pm=(pnpm add)
elif [[ -f yarn.lock ]];      then pm=(yarn add)
elif [[ -f bun.lockb || -f bun.lock ]]; then pm=(bun add)
else pm=(npm install)
fi

echo "Installing recipe '$recipe' with: ${pm[*]} ${pkgs[*]}"
"${pm[@]}" "${pkgs[@]}"

if (( ${#links[@]} > 0 )); then
  echo
  echo "Copy-paste items (copy only what you use):"
  printf '  %s\n' "${links[@]}"
fi
echo "Done. Theme the components to the project design tokens before shipping."
