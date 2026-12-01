#!/usr/bin/env bash
set -euo pipefail

ROOT="${MODULES_DIR:-src/modules}"

err() { echo "error: $*" >&2; exit 1; }

usage() {
  cat <<'EOF'
Penggunaan:
  make mod:<module>                              buat module baru
  make mod:<module> app:<file>                   file baru di application/
  make mod:<module> dom:<file>                   file baru di domain/
  make mod:<module> adp:<adapter>                folder adapter baru
  make file:<file> mod:<module> adp:<adapter>    file baru di adapter/<adapter>/
  make file:<file> mod:<module>                  file baru di root module
EOF
}

valid_name() {
  [[ "$1" =~ ^[a-z][a-z0-9_]*$ ]] \
    || err "nama tidak valid: '$1' (gunakan snake_case: a-z, 0-9, _)"
}

require_dir()   { [[ -d "$1" ]] || err "folder tidak ditemukan: $1"; }
require_file()  { [[ -f "$1" ]] || err "file tidak ditemukan: $1"; }
ensure_absent() { [[ ! -e "$1" ]] || err "sudah ada: $1"; }

# register <dir> <nama>  -> tambahkan `pub mod <nama>;` ke <dir>/mod.rs
register() {
  local modfile="$1/mod.rs" name="$2"
  require_file "$modfile"
  if grep -qE "^[[:space:]]*(pub[[:space:]]+)?mod[[:space:]]+${name}[[:space:]]*;" "$modfile"; then
    return
  fi
  if [[ -s "$modfile" && -n "$(tail -c1 "$modfile")" ]]; then
    echo >> "$modfile"
  fi
  echo "pub mod ${name};" >> "$modfile"
}

# create_file <dir> <nama>
create_file() {
  local dir="$1" name="${2%.rs}"
  valid_name "$name"
  require_dir "$dir"
  require_file "$dir/mod.rs"
  ensure_absent "$dir/$name.rs"
  : > "$dir/$name.rs"
  register "$dir" "$name"
  echo "dibuat: $dir/$name.rs"
}

create_module() {
  local name="$1" base="$ROOT/$1"
  valid_name "$name"
  require_dir "$ROOT"
  ensure_absent "$base"

  mkdir -p "$base"/{adapter/{handler,middleware,repository},application,domain,port}

  printf 'pub mod adapter;\npub mod application;\npub mod domain;\npub mod port;\n' > "$base/mod.rs"
  printf 'pub mod handler;\npub mod middleware;\npub mod repository;\n' > "$base/adapter/mod.rs"
  printf 'pub mod inbound;\npub mod outbound;\n' > "$base/port/mod.rs"
  : > "$base/adapter/handler/mod.rs"
  : > "$base/adapter/middleware/mod.rs"
  : > "$base/adapter/repository/mod.rs"
  : > "$base/application/mod.rs"
  : > "$base/domain/mod.rs"
  : > "$base/port/inbound.rs"
  : > "$base/port/outbound.rs"

  # daftarkan ke src/modules/mod.rs jika file tersebut ada
  [[ -f "$ROOT/mod.rs" ]] && register "$ROOT" "$name"

  echo "module dibuat: $base"
}

create_adapter() {
  local mod="$1" adp="$2" dir="$ROOT/$1/adapter"
  valid_name "$adp"
  require_dir "$dir"
  require_file "$dir/mod.rs"
  ensure_absent "$dir/$adp"
  mkdir "$dir/$adp"
  : > "$dir/$adp/mod.rs"
  register "$dir" "$adp"
  echo "adapter dibuat: $dir/$adp"
}

# ---------- parse argumen ----------
MOD="" FILE="" KIND="" KIND_VAL=""

[[ $# -eq 0 ]] && { usage; exit 0; }

while (($#)); do
  case "$1" in
    -h|--help|help) usage; exit 0 ;;
    mod:*)
      [[ -z "$MOD" ]] || err "mod: hanya boleh diberikan sekali"
      MOD="${1#mod:}"; shift ;;
    file:*)
      [[ -z "$FILE" ]] || err "file: hanya boleh diberikan sekali"
      FILE="${1#file:}"; shift ;;
    app:*|dom:*|adp:*)
      [[ -z "$KIND" ]] || err "hanya satu dari app:/dom:/adp: yang boleh dipakai"
      KIND="${1%%:*}"; KIND_VAL="${1#*:}"
      [[ -n "$KIND_VAL" ]] || err "$KIND: membutuhkan nilai"
      shift ;;
    *) err "argumen tidak dikenal: $1" ;;
  esac
done

[[ -n "$MOD" ]] || err "mod:<nama module> wajib diisi"
valid_name "$MOD"

# ---------- dispatch ----------
if [[ -n "$FILE" ]]; then
  case "$KIND" in
    "")
      require_dir "$ROOT/$MOD"
      create_file "$ROOT/$MOD" "$FILE" ;;
    adp)
      valid_name "$KIND_VAL"
      require_dir "$ROOT/$MOD/adapter/$KIND_VAL"
      create_file "$ROOT/$MOD/adapter/$KIND_VAL" "$FILE" ;;
    *) err "file: tidak bisa digabung dengan $KIND:" ;;
  esac
else
  case "$KIND" in
    "")
      create_module "$MOD" ;;
    app)
      require_dir "$ROOT/$MOD"
      create_file "$ROOT/$MOD/application" "$KIND_VAL" ;;
    dom)
      require_dir "$ROOT/$MOD"
      create_file "$ROOT/$MOD/domain" "$KIND_VAL" ;;
    adp)
      require_dir "$ROOT/$MOD"
      create_adapter "$MOD" "$KIND_VAL" ;;
  esac
fi
