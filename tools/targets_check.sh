#!/usr/bin/env bash
# targets_check.sh -- build and run every published kosh package's tests on
# several targets, from the PUBLISHED release tarballs (what consumers get).
#
#   x86_64   vanic run, LLVM and C backends
#   aarch64  vanic build --target=aarch64-unknown-linux-gnu, run under qemu
#   riscv64  vanic build --target=riscv64-unknown-linux-gnu, run under qemu
#   armhf    vanic build --target=arm-unknown-linux-gnueabihf, run under qemu
#
# Usage: tools/targets_check.sh [VANIC] [TARGETS...]
#   VANIC defaults to `vanic` on PATH; TARGETS default to all four.
# Needs: gh (or curl), tar, and for cross targets the <triple>-gcc linker,
# its libc (libc6-dev-<arch>-cross) and qemu-user. A target whose tools are
# missing is reported as "no-tools", not as a failure.
# Writes a markdown table to targets_report.md (and $GITHUB_STEP_SUMMARY).
set -u
VANIC=${1:-vanic}; shift || true
TARGETS=${*:-"x86_64 aarch64 riscv64 armhf"}
ROOT=$(cd "$(dirname "$0")/.." && pwd)
WORK=${WORK:-$(mktemp -d)}; mkdir -p "$WORK"
REPORT=$ROOT/targets_report.md
# Packages whose tests need hardware or a vendor SDK this check cannot have.
SKIP_RE='^(cuda|rocm|tensorrt)$'
declare -A TRIPLE=([aarch64]=aarch64-unknown-linux-gnu [riscv64]=riscv64-unknown-linux-gnu [armhf]=arm-unknown-linux-gnueabihf)
declare -A GCC=([aarch64]=aarch64-linux-gnu-gcc [riscv64]=riscv64-linux-gnu-gcc [armhf]=arm-linux-gnueabihf-gcc)
declare -A QEMU=([aarch64]=aarch64 [riscv64]=riscv64 [armhf]=arm)
declare -A SYSROOT=([aarch64]=/usr/aarch64-linux-gnu [riscv64]=/usr/riscv64-linux-gnu [armhf]=/usr/arm-linux-gnueabihf)

have_tools() { # target
  local t=$1; [ "$t" = x86_64 ] && return 0
  command -v "${GCC[$t]}" >/dev/null && { command -v "qemu-${QEMU[$t]}-static" >/dev/null || command -v "qemu-${QEMU[$t]}" >/dev/null; } && [ -d "${SYSROOT[$t]}/lib" ]
}
qemu_bin() { command -v "qemu-$1-static" || command -v "qemu-$1"; }

fetch() { # name version -> unpacks into $WORK/vani-<name with dashes>
  local n=$1 v=$2 d="$WORK/vani-${1//_/-}" tgz="$WORK/$1-$2.tar.gz"
  [ -d "$d" ] && return 0
  if command -v gh >/dev/null; then
    gh release download "$n-v$v" -R enthusiasticgeek/kosh-index -p "*.tar.gz" -O "$tgz" >/dev/null 2>&1
  fi
  [ -s "$tgz" ] || curl -fsSL -o "$tgz" "https://github.com/enthusiasticgeek/kosh-index/releases/download/$n-v$v/$n-$v.tar.gz" || return 1
  mkdir -p "$WORK/x" && tar -xzf "$tgz" -C "$WORK/x" && mv "$WORK/x/$n-$v" "$d"
}

# 1. Fetch every package's latest version.
declare -A VER
for f in "$ROOT"/index/*.json; do
  n=$(basename "$f" .json)
  v=$(grep -v '^\s*$' "$f" | tail -1 | sed -E 's/.*"version":"([^"]+)".*/\1/')
  VER[$n]=$v
  fetch "$n" "$v" || echo "fetch failed: $n $v" >&2
done

# 2. Test.
{
  echo "## kosh packages by target"
  echo
  echo "vanic: \`$($VANIC --version 2>&1 | head -1)\`, $(date -u +%Y-%m-%d)"
  echo
  printf '| package | version |'; for t in $TARGETS; do printf ' %s |' "$t"; done; echo
  printf '|---|---|'; for t in $TARGETS; do printf -- '---|'; done; echo
} > "$REPORT"
FAIL=0
for n in $(printf '%s\n' "${!VER[@]}" | sort); do
  d="$WORK/vani-${n//_/-}"
  row="| $n | ${VER[$n]} |"
  tests=$(cd "$d" 2>/dev/null && grep -l "fn main" test/*.vani tests/*.vani 2>/dev/null)
  for t in $TARGETS; do
    if [ ! -d "$d" ]; then row="$row fetch-failed |"; FAIL=1; continue; fi
    if [[ $n =~ $SKIP_RE ]]; then row="$row skip (needs GPU) |"; continue; fi
    if [ -z "$tests" ]; then row="$row no tests |"; continue; fi
    if ! have_tools "$t"; then row="$row no-tools |"; continue; fi
    ok=1
    for tf in $tests; do
      log="$WORK/log-$n-$t-$(basename "$tf" .vani).txt"
      if [ "$t" = x86_64 ]; then
        (cd "$d" && timeout 900 "$VANIC" run "$tf" >"$log" 2>&1 && timeout 900 "$VANIC" run "$tf" --backend=c >>"$log" 2>&1) || ok=0
      else
        bin="$WORK/bin-$n-$t-$(basename "$tf" .vani)"
        if (cd "$d" && CROSS_CC=${GCC[$t]} timeout 900 "$VANIC" build "$tf" --target="${TRIPLE[$t]}" -o "$bin" >"$log" 2>&1); then
          timeout 900 "$(qemu_bin "${QEMU[$t]}")" -L "${SYSROOT[$t]}" "$bin" >>"$log" 2>&1 || { ok=0; echo "(run failed, rc=$?)" >>"$log"; }
        else
          ok=0; echo "(build failed)" >>"$log"
        fi
      fi
      if [ $ok = 0 ] && [ ! -e "$log.reported" ]; then
        echo "FAIL $n $t $tf:" >&2; grep -v '^ \|help:' "$log" | tail -6 | sed 's/^/    /' >&2; touch "$log.reported"
      fi
    done
    if [ $ok = 1 ]; then row="$row pass |"; else row="$row **FAIL** |"; FAIL=1; fi
  done
  echo "$row" >> "$REPORT"
done
echo >> "$REPORT"
echo "Cells: pass = every test program built and ran; no-tools = cross linker/libc/qemu missing on this machine; skip = needs hardware this check cannot have." >> "$REPORT"
cat "$REPORT"
[ -n "${GITHUB_STEP_SUMMARY:-}" ] && cat "$REPORT" >> "$GITHUB_STEP_SUMMARY"
exit $FAIL
