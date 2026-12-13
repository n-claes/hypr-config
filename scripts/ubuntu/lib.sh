# Ubuntu helpers: apt checks and package groups

source "$(dirname "${BASH_SOURCE[0]}")/../lib.sh"

# True when apt has an installable version of the package.
has_candidate() {
    local cand
    cand="$(apt-cache policy "$1" 2>/dev/null | awk '/Candidate:/ {print $2; exit}')"
    [[ -n "$cand" && "$cand" != "(none)" ]]
}

# apt_group "Title" "pkg|explanation" ...
apt_group() {
    local title="$1"; shift
    local entry pkg desc available=() missing=()
    heading "$title"
    for entry in "$@"; do
        pkg="${entry%%|*}"; desc="${entry#*|}"
        printf '  %-30s %s\n' "$pkg" "$desc"
        if has_candidate "$pkg"; then available+=("$pkg"); else missing+=("$pkg"); fi
    done
    if (( ${#missing[@]} )); then
        warn "No apt candidate, skipped: ${missing[*]}"
    fi
    if (( ${#available[@]} == 0 )); then
        warn "Nothing installable in this group."
        return 0
    fi
    if confirm "Install: ${available[*]}?"; then
        run sudo apt install -- "${available[@]}"
    else
        info "Skipped."
    fi
}
