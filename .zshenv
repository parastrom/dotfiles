# Set ZDOTDIR first
ZDOTDIR="$HOME/.config/zsh"

# Ensure PATH has unique entries (zsh builtin - more efficient than manual checks)
typeset -U PATH

# Build PATH - order matters (first = highest priority)
path=(
    $HOME/.local/bin
    $HOME/bin
    $HOME/.cargo/bin
    $HOME/miniconda3/bin
    $HOME/go/bin
    $HOME/dev/cryp/bin
    $HOME/bat-extras/bin
    $HOME/.local/share/solana/install/active_release/bin
    /opt/nvim
    /usr/local/go/bin
    /usr/local/cuda/bin
    /usr/local/bin
    /usr/bin
    $path
)

# Keep JAVA_HOME portable across distributions and JDK versions when java is installed.
if [[ -z "$JAVA_HOME" ]] && command -v java >/dev/null 2>&1; then
    java_bin="$(readlink -f "$(command -v java)")"
    export JAVA_HOME="${java_bin:h:h}"
fi
export PATH

# Source additional env files if they exist
[[ -f "$HOME/.local/bin/env" ]] && . "$HOME/.local/bin/env"
. "/home/tomisin/.local/share/bob/env/env.sh"
[[ -f "$HOME/.local/share/bob/env/env.sh" ]] && . "$HOME/.local/share/bob/env/env.sh"
